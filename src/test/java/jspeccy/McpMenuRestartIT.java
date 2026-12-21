package jspeccy;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Assumptions;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.condition.EnabledOnOs;
import org.junit.jupiter.api.condition.OS;
import org.junit.jupiter.api.io.TempDir;

import java.awt.EventQueue;
import java.awt.GraphicsEnvironment;
import java.awt.SystemTray;
import java.awt.event.ActionEvent;
import java.io.ByteArrayOutputStream;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import java.util.jar.Attributes;
import java.util.jar.JarEntry;
import java.util.jar.JarOutputStream;
import java.util.jar.Manifest;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

@EnabledOnOs(OS.MAC)
class McpMenuRestartIT {
    private static final ObjectMapper JSON = new ObjectMapper();

    @Test
    void packagedServerRestartsThroughMenu(@TempDir Path directory) throws Exception {
        verifyMenuRestart(directory, false, false, false);
    }

    @Test
    void packagedServerRestartsAfterJarIsRebuilt(@TempDir Path directory) throws Exception {
        verifyMenuRestart(directory, true, false, false);
    }

    @Test
    void modernServerRestartsThroughMenu(@TempDir Path directory) throws Exception {
        verifyMenuRestart(directory, false, true, false);
    }

    @Test
    void missingJarDoesNotKillServerAndRestartCanBeRetried(@TempDir Path directory) throws Exception {
        verifyMenuRestart(directory, false, false, true);
    }

    @Test
    void restartStopsOtherServers(@TempDir Path directory) throws Exception {
        verifyMenuRestart(directory, false, false, false, true);
    }

    private void verifyMenuRestart(Path directory, boolean rebuildJar, boolean modern, boolean missingJar)
            throws Exception {
        verifyMenuRestart(directory, rebuildJar, modern, missingJar, false);
    }

    private void verifyMenuRestart(Path directory, boolean rebuildJar, boolean modern, boolean missingJar,
                                   boolean withPeer) throws Exception {
        Assumptions.assumeFalse(GraphicsEnvironment.isHeadless());
        Assumptions.assumeTrue(SystemTray.isSupported());

        Path agent = directory.resolve("menu-agent.jar");
        Manifest manifest = new Manifest();
        manifest.getMainAttributes().put(Attributes.Name.MANIFEST_VERSION, "1.0");
        manifest.getMainAttributes().putValue("Premain-Class", MenuClickAgent.class.getName());
        String classFile = MenuClickAgent.class.getName().replace('.', '/') + ".class";
        try (JarOutputStream jar = new JarOutputStream(Files.newOutputStream(agent), manifest);
             var bytes = MenuClickAgent.class.getClassLoader().getResourceAsStream(classFile)) {
            jar.putNextEntry(new JarEntry(classFile));
            bytes.transferTo(jar);
            jar.closeEntry();
        }

        Path serverJar = directory.resolve("jspeccy.jar");
        Files.copy(Path.of("target/jspeccy.jar"), serverJar);
        Path log = directory.resolve("server.log");
        Process process = new ProcessBuilder(
                Path.of(System.getProperty("java.home"), "bin", "java").toString(),
                "-D" + McpProcessRestart.SCOPE_PROPERTY + "=" + directory,
                "-javaagent:" + agent + "=" + directory,
                "-jar", serverJar.toString(), "--spring.profiles.active=mcp")
                .redirectError(log.toFile()).start();
        Process peer = null;
        var executor = Executors.newSingleThreadExecutor();
        try (var input = new BufferedWriter(new OutputStreamWriter(process.getOutputStream(), StandardCharsets.UTF_8));
             var output = new BufferedReader(new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8))) {
            String meta = "\"_meta\":{\"io.modelcontextprotocol/protocolVersion\":\"2026-07-28\","
                    + "\"io.modelcontextprotocol/clientCapabilities\":{}}";
            if (modern) {
                input.write("{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/call\","
                        + "\"params\":{" + meta + ",\"name\":\"open_emulator\",\"arguments\":{}}}\n");
            } else {
                input.write("{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"initialize\","
                        + "\"params\":{\"protocolVersion\":\"2025-03-26\",\"capabilities\":{},"
                        + "\"clientInfo\":{\"name\":\"test\",\"version\":\"1\"}}}\n");
                input.write("{\"jsonrpc\":\"2.0\",\"method\":\"notifications/initialized\",\"params\":{}}\n");
            }
            input.flush();
            JsonNode initial = read(output, executor);
            assertEquals(1, initial.path("id").asInt());
            String id = modern ? JSON.readTree(initial.path("result").path("content").get(0).path("text").asText())
                    .path("emulator_id").asText() : "";
            input.write("{\"jsonrpc\":\"2.0\",\"id\":2,\"method\":\"tools/call\","
                    + "\"params\":{" + (modern ? meta + "," : "")
                    + "\"name\":\"set_model\",\"arguments\":{\"model\":\"SPECTRUM128K\""
                    + (modern ? ",\"emulator_id\":\"" + id + "\"" : "") + "}}}\n");
            input.flush();
            assertEquals(2, read(output, executor).path("id").asInt());

            if (withPeer) {
                var peerBuilder = new ProcessBuilder(
                        Path.of(System.getProperty("java.home"), "bin", "java").toString(),
                        "-D" + McpProcessRestart.SCOPE_PROPERTY + "=" + directory,
                        "-Djava.awt.headless=true", "-jar", serverJar.toString())
                        .redirectError(directory.resolve("peer.log").toFile());
                peerBuilder.environment().put("SPRING_PROFILES_ACTIVE", "mcp");
                peer = peerBuilder.start();
                var peerInput = new BufferedWriter(new OutputStreamWriter(peer.getOutputStream(), StandardCharsets.UTF_8));
                var peerOutput = new BufferedReader(new InputStreamReader(peer.getInputStream(), StandardCharsets.UTF_8));
                peerInput.write("{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"initialize\","
                        + "\"params\":{\"protocolVersion\":\"2025-03-26\",\"capabilities\":{},"
                        + "\"clientInfo\":{\"name\":\"peer\",\"version\":\"1\"}}}\n");
                peerInput.flush();
                assertEquals(1, read(peerOutput, executor).path("id").asInt());
            }
            if (rebuildJar) {
                rewriteJarInPlace(serverJar);
            }
            if (missingJar) {
                Path backup = directory.resolve("server-backup.jar");
                Files.move(serverJar, backup);
                Files.writeString(directory.resolve("click"), "restart");
                long failureDeadline = System.nanoTime() + TimeUnit.SECONDS.toNanos(25);
                while (!Files.readString(log).contains("Server JAR is missing or unreadable")
                        && process.isAlive() && System.nanoTime() < failureDeadline) {
                    Thread.sleep(25);
                }
                assertTrue(Files.readString(log).contains("Server JAR is missing or unreadable"), Files.readString(log));
                input.write("{\"jsonrpc\":\"2.0\",\"id\":9,\"method\":\"tools/call\","
                        + "\"params\":{\"name\":\"get_status\",\"arguments\":{}}}\n");
                input.flush();
                JsonNode stillRunning = read(output, executor);
                assertEquals(9, stillRunning.path("id").asInt());
                JsonNode status = JSON.readTree(stillRunning.path("result").path("content").get(0).path("text").asText());
                assertEquals("SPECTRUM128K", status.path("model").asText());
                Files.move(backup, serverJar);
            }
            Files.writeString(directory.resolve(missingJar ? "click-again" : "click"), "restart");
            long deadline = System.nanoTime() + TimeUnit.SECONDS.toNanos(25);
            while (!Files.exists(directory.resolve("restarted")) && process.isAlive() && System.nanoTime() < deadline) {
                Thread.sleep(25);
            }
            assertTrue(Files.exists(directory.resolve("restarted")), Files.readString(log));
            if (peer != null) {
                assertTrue(peer.waitFor(10, TimeUnit.SECONDS), "other server did not stop");
            }
            if (modern) {
                String previousId = id;
                input.write("{\"jsonrpc\":\"2.0\",\"id\":4,\"method\":\"tools/call\","
                        + "\"params\":{" + meta + ",\"name\":\"open_emulator\",\"arguments\":{}}}\n");
                input.flush();
                JsonNode opened = read(output, executor);
                id = JSON.readTree(opened.path("result").path("content").get(0).path("text").asText())
                        .path("emulator_id").asText();
                assertTrue(!id.isBlank() && !id.equals(previousId));
            }
            input.write("{\"jsonrpc\":\"2.0\",\"id\":3,\"method\":\"tools/call\","
                    + "\"params\":{" + (modern ? meta + "," : "") + "\"name\":\"get_status\",\"arguments\":{"
                    + (modern ? "\"emulator_id\":\"" + id + "\"" : "") + "}}}\n");
            input.flush();
            JsonNode result = read(output, executor);
            assertEquals(3, result.path("id").asInt());
            JsonNode status = JSON.readTree(result.path("result").path("content").get(0).path("text").asText());
            assertEquals("SPECTRUM48K", status.path("model").asText(), Files.readString(log));
            input.close();
            assertTrue(process.waitFor(20, TimeUnit.SECONDS), "server did not stop after stdin closed");
        } finally {
            process.destroyForcibly();
            process.waitFor(10, TimeUnit.SECONDS);
            if (peer != null) {
                peer.destroyForcibly();
                peer.waitFor(10, TimeUnit.SECONDS);
            }
            executor.shutdownNow();
        }
    }

    private static void rewriteJarInPlace(Path path) throws Exception {
        var buffer = new ByteArrayOutputStream();
        try (var source = new ZipInputStream(Files.newInputStream(path));
             var target = new ZipOutputStream(buffer)) {
            target.putNextEntry(new ZipEntry("test-padding"));
            target.write(new byte[1024]);
            target.closeEntry();
            ZipEntry entry;
            while ((entry = source.getNextEntry()) != null) {
                target.putNextEntry(new ZipEntry(entry));
                source.transferTo(target);
                target.closeEntry();
            }
        }
        Files.write(path, buffer.toByteArray());
    }

    private static JsonNode read(BufferedReader reader, java.util.concurrent.ExecutorService executor) throws Exception {
        return JSON.readTree(executor.submit(reader::readLine).get(25, TimeUnit.SECONDS));
    }

    public static final class MenuClickAgent {
        public static void premain(String directory) {
            try {
                Path root = Path.of(directory);
                if (Files.exists(root.resolve("started"))) {
                    Files.writeString(root.resolve("restarted"), "restarted");
                    return;
                }
                Files.writeString(root.resolve("started"), "started");
            } catch (Exception e) {
                throw new IllegalStateException(e);
            }
            Thread worker = new Thread(() -> {
                try {
                    Path root = Path.of(directory);
                    for (String trigger : new String[]{"click", "click-again"}) {
                        while (!Files.exists(root.resolve(trigger))) {
                            Thread.sleep(25);
                        }
                        while (SystemTray.getSystemTray().getTrayIcons().length == 0) {
                            Thread.sleep(25);
                        }
                        EventQueue.invokeAndWait(() -> {
                            var popup = SystemTray.getSystemTray().getTrayIcons()[0].getPopupMenu();
                            for (int i = 0; i < popup.getItemCount(); i++) {
                                var item = popup.getItem(i);
                                if ("Restart".equals(item.getLabel())) {
                                    item.dispatchEvent(new ActionEvent(item, ActionEvent.ACTION_PERFORMED, "Restart"));
                                    break;
                                }
                            }
                        });
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }, "test-menu-click");
            worker.setDaemon(true);
            worker.start();
        }
    }
}
