package jspeccy;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.condition.EnabledOnOs;
import org.junit.jupiter.api.condition.OS;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.api.parallel.Execution;
import org.junit.jupiter.api.parallel.ExecutionMode;
import org.junit.jupiter.api.parallel.Isolated;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.InputStreamReader;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

@Isolated("MCP subprocess lifecycle tests must not compete with other test JVMs")
@Execution(ExecutionMode.SAME_THREAD)
class McpSingletonServerTest {
    private static final ObjectMapper JSON = new ObjectMapper();
    private static final String INITIALIZE = "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"initialize\","
            + "\"params\":{\"protocolVersion\":\"2025-03-26\",\"capabilities\":{},"
            + "\"clientInfo\":{\"name\":\"test\",\"version\":\"1\"}}}\n";

    @Test
    @DisplayName("Reconnect starts another session without interrupting the existing client")
    void reconnectStartsAnotherSessionWithoutInterruptingTheExistingClient(@TempDir Path home) throws Exception {
        List<Process> processes = new ArrayList<>();
        var executor = Executors.newCachedThreadPool();
        try {
            Process first = start(home, false);
            processes.add(first);
            var firstInput = new BufferedWriter(new OutputStreamWriter(first.getOutputStream(), StandardCharsets.UTF_8));
            var firstOutput = new BufferedReader(new InputStreamReader(first.getInputStream(), StandardCharsets.UTF_8));
            firstInput.write(INITIALIZE);
            firstInput.flush();
            String firstReply = executor.submit(firstOutput::readLine).get(40, TimeUnit.SECONDS);
            assertNotNull(firstReply);
            assertEquals(1, JSON.readTree(firstReply).path("id").asInt());
            firstInput.write("{\"jsonrpc\":\"2.0\",\"method\":\"notifications/initialized\",\"params\":{}}\n");
            firstInput.flush();

            Process second = start(home, false);
            processes.add(second);
            var secondInput = new BufferedWriter(new OutputStreamWriter(second.getOutputStream(), StandardCharsets.UTF_8));
            var secondOutput = new BufferedReader(new InputStreamReader(second.getInputStream(), StandardCharsets.UTF_8));
            secondInput.write(INITIALIZE);
            secondInput.flush();
            String secondReply = executor.submit(secondOutput::readLine).get(40, TimeUnit.SECONDS);
            assertNotNull(secondReply, "reconnecting should not be rejected while the old session is alive");
            assertEquals(1, JSON.readTree(secondReply).path("id").asInt());
            secondInput.write("{\"jsonrpc\":\"2.0\",\"method\":\"notifications/initialized\",\"params\":{}}\n");
            secondInput.flush();
            assertTrue(first.isAlive(), "reconnecting must not terminate another client");

            firstInput.write("{\"jsonrpc\":\"2.0\",\"id\":2,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"set_model\",\"arguments\":{\"model\":\"SPECTRUM128K\"}}}\n");
            firstInput.flush();
            String modelReply = executor.submit(firstOutput::readLine).get(20, TimeUnit.SECONDS);
            assertNotNull(modelReply);
            assertEquals(2, JSON.readTree(modelReply).path("id").asInt());
            JsonNode modelResult = JSON.readTree(JSON.readTree(modelReply)
                    .path("result").path("content").get(0).path("text").asText());
            assertEquals("SPECTRUM128K", modelResult.path("model").asText());
            secondInput.write("{\"jsonrpc\":\"2.0\",\"id\":3,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_status\",\"arguments\":{}}}\n");
            secondInput.flush();
            String statusReply = executor.submit(secondOutput::readLine).get(20, TimeUnit.SECONDS);
            assertNotNull(statusReply);
            JsonNode status = JSON.readTree(JSON.readTree(statusReply)
                    .path("result").path("content").get(0).path("text").asText());
            assertEquals("SPECTRUM48K", status.path("model").asText(), "sessions must have separate state");
            secondInput.close();
            assertTrue(second.waitFor(20, TimeUnit.SECONDS));
            assertTrue(first.isAlive(), "disconnecting another session must not terminate the first");
            firstInput.close();
            assertTrue(first.waitFor(20, TimeUnit.SECONDS));
        } finally {
            for (Process process : processes) {
                process.destroyForcibly();
                process.waitFor(10, TimeUnit.SECONDS);
            }
            executor.shutdownNow();
        }
    }

    @Test
    @DisplayName("Simultaneous starts allow one server and release lock after crash")
    void simultaneousStartsAllowOneServerAndReleaseLockAfterCrash(@TempDir Path home) throws Exception {
        List<Process> processes = new ArrayList<>();
        var executor = Executors.newCachedThreadPool();
        try {
            for (int i = 0; i < 3; i++) {
                processes.add(start(home, true, true));
            }
            List<java.util.concurrent.Future<String>> replies = new ArrayList<>();
            for (Process process : processes) {
                var input = new BufferedWriter(new OutputStreamWriter(process.getOutputStream(), StandardCharsets.UTF_8));
                try {
                    input.write(INITIALIZE);
                    input.flush();
                } catch (IOException ignored) {
                    // A losing process may already have exited.
                }
                var output = new BufferedReader(new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8));
                replies.add(executor.submit(output::readLine));
            }
            Process winner = null;
            int successful = 0;
            for (int i = 0; i < processes.size(); i++) {
                String reply = replies.get(i).get(40, TimeUnit.SECONDS);
                if (reply != null) {
                    JsonNode response = JSON.readTree(reply);
                    assertEquals(1, response.path("id").asInt());
                    assertEquals("jspeccy-mcp", response.path("result").path("serverInfo").path("name").asText());
                    winner = processes.get(i);
                    successful++;
                } else {
                    Process rejected = processes.get(i);
                    assertTrue(rejected.waitFor(10, TimeUnit.SECONDS));
                    assertTrue(rejected.exitValue() != 0);
                    assertTrue(new String(rejected.getErrorStream().readAllBytes(), StandardCharsets.UTF_8)
                            .contains("Another JSpeccy MCP server is already running."));
                }
            }
            assertEquals(1, successful);
            assertNotNull(winner);
            winner.destroyForcibly();
            assertTrue(winner.waitFor(10, TimeUnit.SECONDS));

            Process replacement = start(home);
            processes.add(replacement);
            var input = new BufferedWriter(new OutputStreamWriter(replacement.getOutputStream(), StandardCharsets.UTF_8));
            input.write(INITIALIZE);
            input.flush();
            var output = new BufferedReader(new InputStreamReader(replacement.getInputStream(), StandardCharsets.UTF_8));
            String reply = executor.submit(output::readLine).get(40, TimeUnit.SECONDS);
            assertNotNull(reply);
            assertEquals(1, JSON.readTree(reply).path("id").asInt());
        } finally {
            for (Process process : processes) {
                process.destroyForcibly();
                process.waitFor(10, TimeUnit.SECONDS);
            }
            executor.shutdownNow();
        }
    }

    @Test
    @DisplayName("Reconnects immediately after client disconnect")
    void reconnectsImmediatelyAfterClientDisconnect(@TempDir Path home) throws Exception {
        List<Process> processes = new ArrayList<>();
        var executor = Executors.newCachedThreadPool();
        try {
            for (int i = 0; i < 4; i++) {
                Process process = start(home);
                processes.add(process);
                var input = new BufferedWriter(new OutputStreamWriter(process.getOutputStream(), StandardCharsets.UTF_8));
                input.write(INITIALIZE);
                input.flush();
                var output = new BufferedReader(new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8));
                String reply = executor.submit(output::readLine).get(40, TimeUnit.SECONDS);
                assertNotNull(reply, "reconnect " + i + " should receive an initialize response");
                assertEquals(1, JSON.readTree(reply).path("id").asInt());
                input.close();
            }
            for (Process process : processes) {
                assertTrue(process.waitFor(20, TimeUnit.SECONDS));
                assertEquals(0, process.exitValue());
            }
        } finally {
            for (Process process : processes) {
                process.destroyForcibly();
                process.waitFor(10, TimeUnit.SECONDS);
            }
            executor.shutdownNow();
        }
    }

    @Test
    @DisplayName("Reconnect waits for previous server to release lock")
    void reconnectWaitsForPreviousServerToReleaseLock(@TempDir Path home) throws Exception {
        Process holder = startProbe(home, LockHolderProbe.class);
        Process replacement = null;
        var executor = Executors.newCachedThreadPool();
        try {
            var holderOutput = new BufferedReader(new InputStreamReader(holder.getInputStream(), StandardCharsets.UTF_8));
            assertEquals("ready", executor.submit(holderOutput::readLine).get(25, TimeUnit.SECONDS));
            replacement = start(home);
            assertFalse(replacement.waitFor(2, TimeUnit.SECONDS), "reconnect must wait for the previous lock");
            holder.getOutputStream().close();
            assertTrue(holder.waitFor(10, TimeUnit.SECONDS));

            var input = new BufferedWriter(new OutputStreamWriter(replacement.getOutputStream(), StandardCharsets.UTF_8));
            input.write(INITIALIZE);
            input.flush();
            var output = new BufferedReader(new InputStreamReader(replacement.getInputStream(), StandardCharsets.UTF_8));
            String reply = executor.submit(output::readLine).get(40, TimeUnit.SECONDS);
            assertNotNull(reply);
            assertEquals(1, JSON.readTree(reply).path("id").asInt());
        } finally {
            if (replacement != null) {
                replacement.destroyForcibly();
                replacement.waitFor(10, TimeUnit.SECONDS);
            }
            holder.destroyForcibly();
            holder.waitFor(10, TimeUnit.SECONDS);
            executor.shutdownNow();
        }
    }

    @Test
    @DisplayName("Running legacy server blocks startup")
    @EnabledOnOs(OS.MAC)
    void runningLegacyServerBlocksStartup(@TempDir Path home) throws Exception {
        Process legacy = startProbe(home, LegacyServerProbe.class);
        Process contender = null;
        var executor = Executors.newSingleThreadExecutor();
        try {
            var output = new BufferedReader(new InputStreamReader(legacy.getInputStream(), StandardCharsets.UTF_8));
            assertEquals("ready", executor.submit(output::readLine).get(25, TimeUnit.SECONDS));
            contender = start(home, true, true);
            assertTrue(contender.waitFor(20, TimeUnit.SECONDS));
            assertTrue(contender.exitValue() != 0);
            assertTrue(new String(contender.getErrorStream().readAllBytes(), StandardCharsets.UTF_8)
                    .contains("Another JSpeccy MCP server is already running."));
            assertTrue(legacy.isAlive());
        } finally {
            if (contender != null) {
                contender.destroyForcibly();
                contender.waitFor(10, TimeUnit.SECONDS);
            }
            legacy.destroyForcibly();
            legacy.waitFor(10, TimeUnit.SECONDS);
            executor.shutdownNow();
        }
    }

    @Test
    @DisplayName("Reconnect waits for previous registration to disappear")
    @EnabledOnOs(OS.MAC)
    void reconnectWaitsForPreviousRegistrationToDisappear(@TempDir Path home) throws Exception {
        Process legacy = startProbe(home, LegacyServerProbe.class);
        Process replacement = null;
        var executor = Executors.newCachedThreadPool();
        try {
            var legacyOutput = new BufferedReader(new InputStreamReader(legacy.getInputStream(), StandardCharsets.UTF_8));
            assertEquals("ready", executor.submit(legacyOutput::readLine).get(25, TimeUnit.SECONDS));
            replacement = start(home);
            assertFalse(replacement.waitFor(2, TimeUnit.SECONDS), "reconnect must wait for the previous process");
            legacy.getOutputStream().close();
            assertTrue(legacy.waitFor(10, TimeUnit.SECONDS));
            var input = new BufferedWriter(new OutputStreamWriter(replacement.getOutputStream(), StandardCharsets.UTF_8));
            input.write(INITIALIZE);
            input.flush();
            var output = new BufferedReader(new InputStreamReader(replacement.getInputStream(), StandardCharsets.UTF_8));
            String reply = executor.submit(output::readLine).get(40, TimeUnit.SECONDS);
            assertNotNull(reply);
            assertEquals(1, JSON.readTree(reply).path("id").asInt());
        } finally {
            if (replacement != null) {
                replacement.destroyForcibly();
                replacement.waitFor(10, TimeUnit.SECONDS);
            }
            legacy.destroyForcibly();
            legacy.waitFor(10, TimeUnit.SECONDS);
            executor.shutdownNow();
        }
    }

    private static Process startProbe(Path home, Class<?> probe) throws Exception {
        String java = Path.of(System.getProperty("java.home"), "bin", "java").toString();
        String classpath = System.getProperty("surefire.test.class.path", System.getProperty("java.class.path"));
        return new ProcessBuilder(java, "-Duser.home=" + home,
                "-D" + McpProcessRestart.SCOPE_PROPERTY + "=" + home,
                "-cp", classpath, probe.getName()).start();
    }

    private static Process start(Path home) throws Exception {
        return start(home, true, false);
    }

    private static Process start(Path home, boolean singleton) throws Exception {
        return start(home, singleton, false);
    }

    private static Process start(Path home, boolean singleton, boolean captureError) throws Exception {
        String java = Path.of(System.getProperty("java.home"), "bin", "java").toString();
        String classpath = System.getProperty("surefire.test.class.path", System.getProperty("java.class.path"));
        var command = new ArrayList<>(List.of(java, "-Duser.home=" + home,
                "-D" + McpProcessRestart.SCOPE_PROPERTY + "=" + home,
                "-Djava.awt.headless=true"));
        if (singleton) {
            command.add("-D" + JSpeccyApplication.MCP_SINGLETON_PROPERTY + "=true");
        }
        command.addAll(List.of("-cp", classpath, JSpeccyApplication.class.getName(), "mcp"));
        ProcessBuilder processBuilder = new ProcessBuilder(command);
        if (!captureError) {
            processBuilder.redirectError(ProcessBuilder.Redirect.DISCARD);
        }
        return processBuilder.start();
    }

    public static final class LegacyServerProbe {
        public static void main(String[] args) throws Exception {
            McpServerRegistry.register();
            System.out.println("ready");
            System.out.flush();
            System.in.read();
        }
    }

    public static final class LockHolderProbe {
        public static void main(String[] args) throws Exception {
            try (McpServerLock lock = McpServerLock.acquire()) {
                if (lock == null) {
                    throw new IllegalStateException("Could not acquire lock");
                }
                System.out.println("ready");
                System.out.flush();
                System.in.read();
            }
        }
    }
}
