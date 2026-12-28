package jspeccy;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.condition.EnabledOnOs;
import org.junit.jupiter.api.condition.OS;
import org.junit.jupiter.api.io.TempDir;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

class McpRestartIntegrationTest {
    private static final ObjectMapper JSON = new ObjectMapper();

    @Test
    @DisplayName("Restart preserves stdio connection and process id")
    @EnabledOnOs(OS.MAC)
    void restartPreservesStdioConnectionAndProcessId(@TempDir Path directory) throws Exception {
        verifyRestart(directory);
    }

    @Test
    @DisplayName("Singleton restart does not terminate an independent session")
    @EnabledOnOs(OS.MAC)
    void singletonRestartDoesNotTerminateAnIndependentSession(@TempDir Path directory) throws Exception {
        String java = Path.of(System.getProperty("java.home"), "bin", "java").toString();
        String classpath = System.getProperty("surefire.test.class.path", System.getProperty("java.class.path"));
        Path peerLog = directory.resolve("peer.log");
        Process peer = new ProcessBuilder(java, "-Duser.home=" + directory,
                "-D" + McpProcessRestart.SCOPE_PROPERTY + "=" + directory,
                "-Djava.awt.headless=true", "-cp", classpath, JSpeccyApplication.class.getName(), "mcp")
                .redirectError(peerLog.toFile()).start();
        Process guard = null;
        var executor = Executors.newSingleThreadExecutor();
        try (var input = new BufferedWriter(new OutputStreamWriter(peer.getOutputStream(), StandardCharsets.UTF_8));
             var output = new BufferedReader(new InputStreamReader(peer.getInputStream(), StandardCharsets.UTF_8))) {
            input.write("{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"initialize\","
                    + "\"params\":{\"protocolVersion\":\"2025-03-26\",\"capabilities\":{},"
                    + "\"clientInfo\":{\"name\":\"peer\",\"version\":\"1\"}}}\n");
            input.write("{\"jsonrpc\":\"2.0\",\"method\":\"notifications/initialized\",\"params\":{}}\n");
            input.flush();
            assertEquals(1, read(output, executor, peerLog).path("id").asInt());

            guard = new ProcessBuilder(java, "-Duser.home=" + directory,
                    "-D" + McpProcessRestart.SCOPE_PROPERTY + "=" + directory,
                    "-D" + JSpeccyApplication.MCP_SINGLETON_PROPERTY + "=true",
                    "-cp", classpath, RestartGuardProbe.class.getName()).start();
            assertTrue(guard.waitFor(20, TimeUnit.SECONDS));
            String result = new String(guard.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
            assertTrue(result.contains("Another JSpeccy MCP server is running"), result);
            assertTrue(peer.isAlive(), "singleton restart must not terminate another session");
            input.write("{\"jsonrpc\":\"2.0\",\"id\":2,\"method\":\"ping\"}\n");
            input.flush();
            assertEquals(2, read(output, executor, peerLog).path("id").asInt());
        } finally {
            if (guard != null) {
                guard.destroyForcibly();
                guard.waitFor(10, TimeUnit.SECONDS);
            }
            peer.destroyForcibly();
            peer.waitFor(10, TimeUnit.SECONDS);
            executor.shutdownNow();
        }
    }

    private void verifyRestart(Path directory) throws Exception {
        String java = Path.of(System.getProperty("java.home"), "bin", "java").toString();
        String classpath = System.getProperty("surefire.test.class.path", System.getProperty("java.class.path"));
        var command = new ArrayList<String>();
        command.add(java);
        command.add("-Duser.home=" + directory);
        command.add("-D" + McpProcessRestart.SCOPE_PROPERTY + "=" + directory);
        command.add("-Djava.awt.headless=true");
        command.addAll(List.of("-cp", classpath, RestartProbe.class.getName(), directory.toString()));
        Path log = directory.resolve("server.log");
        Process process = new ProcessBuilder(command).redirectError(log.toFile()).start();
        Path peerLog = directory.resolve("peer.log");
        Process peer = new ProcessBuilder(java, "-Duser.home=" + directory,
                "-D" + McpProcessRestart.SCOPE_PROPERTY + "=" + directory,
                "-Djava.awt.headless=true", "-cp", classpath, JSpeccyApplication.class.getName(), "mcp")
                .redirectError(peerLog.toFile()).start();
        var executor = Executors.newSingleThreadExecutor();
        try (var input = new BufferedWriter(new OutputStreamWriter(process.getOutputStream(), StandardCharsets.UTF_8));
             var output = new BufferedReader(new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8));
             var peerInput = new BufferedWriter(new OutputStreamWriter(peer.getOutputStream(), StandardCharsets.UTF_8));
             var peerOutput = new BufferedReader(new InputStreamReader(peer.getInputStream(), StandardCharsets.UTF_8))) {
            long pid = process.pid();
            input.write("{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"initialize\","
                    + "\"params\":{\"protocolVersion\":\"2025-03-26\",\"capabilities\":{},"
                    + "\"clientInfo\":{\"name\":\"test\",\"version\":\"1\"}}}\n");
            input.flush();
            assertEquals(1, read(output, executor, log).path("id").asInt());
            peerInput.write("{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"initialize\","
                    + "\"params\":{\"protocolVersion\":\"2025-03-26\",\"capabilities\":{},"
                    + "\"clientInfo\":{\"name\":\"peer\",\"version\":\"1\"}}}\n");
            peerInput.write("{\"jsonrpc\":\"2.0\",\"method\":\"notifications/initialized\",\"params\":{}}\n");
            peerInput.flush();
            assertEquals(1, read(peerOutput, executor, peerLog).path("id").asInt());
            input.write("{\"jsonrpc\":\"2.0\",\"method\":\"notifications/initialized\",\"params\":{}}\n");
            input.write("{\"jsonrpc\":\"2.0\",\"id\":3,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"set_model\",\"arguments\":{\"model\":\"SPECTRUM128K\"}}}\n");
            input.flush();
            assertEquals(3, read(output, executor, log).path("id").asInt());
            Files.writeString(directory.resolve("restart-1"), "restart");
            awaitFile(directory.resolve("restarted-1"));
            assertEquals(pid, process.pid());
            assertTrue(process.isAlive());
            assertTrue(peer.isAlive(), "restarting must not stop another MCP session");
            peerInput.write("{\"jsonrpc\":\"2.0\",\"id\":2,\"method\":\"ping\"}\n");
            peerInput.flush();
            assertEquals(2, read(peerOutput, executor, peerLog).path("id").asInt());

            input.write("{\"jsonrpc\":\"2.0\",\"id\":2,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_status\",\"arguments\":{}}}\n");
            input.flush();
            JsonNode reply = read(output, executor, log);
            assertEquals(2, reply.path("id").asInt());
            JsonNode status = JSON.readTree(reply.path("result").path("content").get(0).path("text").asText());
            assertEquals("SPECTRUM48K", status.path("model").asText());

            Files.writeString(directory.resolve("restart-2"), "restart");
            awaitFile(directory.resolve("restarted-2"));
            input.write("{\"jsonrpc\":\"2.0\",\"id\":4,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_status\",\"arguments\":{}}}\n");
            input.flush();
            assertEquals(4, read(output, executor, log).path("id").asInt());
            input.close();
            assertTrue(process.waitFor(20, TimeUnit.SECONDS), "server did not stop after stdin closed");
            assertTrue(peer.isAlive());
            peerInput.close();
            assertTrue(peer.waitFor(20, TimeUnit.SECONDS), "peer did not stop after stdin closed");
        } finally {
            process.destroyForcibly();
            process.waitFor(10, TimeUnit.SECONDS);
            peer.destroyForcibly();
            peer.waitFor(10, TimeUnit.SECONDS);
            executor.shutdownNow();
        }
    }

    private static JsonNode read(BufferedReader reader, java.util.concurrent.ExecutorService executor, Path log)
            throws Exception {
        String line = executor.submit(reader::readLine).get(25, TimeUnit.SECONDS);
        assertNotNull(line, () -> {
            try {
                return "Server closed stdout; stderr:\n" + Files.readString(log);
            } catch (Exception e) {
                return "Server closed stdout; could not read stderr: " + e;
            }
        });
        return JSON.readTree(line);
    }

    private static void awaitFile(Path file) throws Exception {
        long deadline = System.nanoTime() + TimeUnit.SECONDS.toNanos(20);
        while (!Files.exists(file) && System.nanoTime() < deadline) {
            Thread.sleep(50);
        }
        assertTrue(Files.exists(file), "process did not restart");
    }

    public static final class RestartProbe {
        public static void main(String[] args) throws Exception {
            Path directory = Path.of(args[0]);
            int generation = 0;
            if (System.getProperty(McpProcessRestart.PROPERTY) != null) {
                generation = Files.exists(directory.resolve("restarted-1")) ? 2 : 1;
                Files.writeString(directory.resolve("restarted-" + generation), "restarted");
            }
            int next = generation + 1;
            Thread restart = new Thread(() -> {
                try {
                    while (!Files.exists(directory.resolve("restart-" + next))) {
                        Thread.sleep(20);
                    }
                    McpProcessRestart.restart("2025-03-26");
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                }
            });
            restart.setDaemon(true);
            restart.start();
            JSpeccyApplication.main(new String[]{"mcp"});
        }
    }

    public static final class RestartGuardProbe {
        public static void main(String[] args) {
            if (System.getProperty(McpProcessRestart.PROPERTY) != null) {
                System.out.println("unexpected restart");
                return;
            }
            System.out.println(McpProcessRestart.restart("2025-03-26"));
        }
    }
}
