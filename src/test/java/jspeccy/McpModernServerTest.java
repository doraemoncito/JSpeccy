package jspeccy;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.api.parallel.Isolated;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.Map;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

@Isolated("MCP subprocess lifecycle tests must not compete with other test JVMs")
class McpModernServerTest {
    private static final ObjectMapper JSON = new ObjectMapper();
    private static final Map<String, Object> META = Map.of(
            "io.modelcontextprotocol/protocolVersion", "2026-07-28",
            "io.modelcontextprotocol/clientCapabilities", Map.of());

    @Test
    @DisplayName("Modern discovery and explicit emulator calls work without initialization")
    void modernDiscoveryAndExplicitEmulatorCallsWorkWithoutInitialization(@TempDir Path home) throws Exception {
        String java = Path.of(System.getProperty("java.home"), "bin", "java").toString();
        String classpath = System.getProperty("surefire.test.class.path", System.getProperty("java.class.path"));
        Process process = new ProcessBuilder(java, "-Duser.home=" + home,
                "-D" + McpProcessRestart.SCOPE_PROPERTY + "=" + home, "-Djava.awt.headless=true", "-cp", classpath,
                JSpeccyApplication.class.getName(), "mcp")
                .redirectError(ProcessBuilder.Redirect.DISCARD).start();
        var executor = Executors.newSingleThreadExecutor();
        try (var input = new BufferedWriter(new OutputStreamWriter(process.getOutputStream(), StandardCharsets.UTF_8));
             var output = new BufferedReader(new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8))) {
            JsonNode discover = request(input, output, executor, 1, "server/discover", Map.of("_meta", META));
            assertEquals("complete", discover.path("result").path("resultType").asText());
            assertEquals("2026-07-28", discover.path("result").path("supportedVersions").get(0).asText());
            assertEquals("1.1.0", discover.path("result").path("_meta")
                    .path("io.modelcontextprotocol/serverInfo").path("version").asText());
            assertTrue(discover.path("result").path("capabilities").has("tools"));
            assertTrue(discover.path("result").has("ttlMs"));
            assertTrue(discover.path("result").has("cacheScope"));

            var invalidMeta = Map.of("io.modelcontextprotocol/protocolVersion", "1900-01-01",
                    "io.modelcontextprotocol/clientCapabilities", Map.of());
            JsonNode unsupported = request(input, output, executor, 2, "tools/list", Map.of("_meta", invalidMeta));
            assertEquals(-32022, unsupported.path("error").path("code").asInt());
            assertEquals("2026-07-28", unsupported.path("error").path("data").path("supported").get(0).asText());
            assertEquals(-32602, request(input, output, executor, 3, "tools/list", Map.of())
                    .path("error").path("code").asInt());

            JsonNode list = request(input, output, executor, 4, "tools/list", Map.of("_meta", META)).path("result");
            assertEquals("complete", list.path("resultType").asText());
            assertEquals(32, list.path("tools").size());
            assertTrue(list.has("ttlMs"));
            assertTrue(list.has("cacheScope"));
            assertEquals("open_emulator", list.path("tools").get(0).path("name").asText());
            JsonNode statusDefinition = null;
            for (JsonNode tool : list.path("tools")) {
                if ("get_status".equals(tool.path("name").asText())) {
                    statusDefinition = tool;
                }
            }
            assertTrue(statusDefinition != null && statusDefinition.path("inputSchema").path("required")
                    .toString().contains("\"emulator_id\""));
            assertEquals(list.path("tools"), request(input, output, executor, 5, "tools/list", Map.of("_meta", META))
                    .path("result").path("tools"));
            assertEquals(-32602, request(input, output, executor, 10, "tools/list",
                    Map.of("_meta", META, "cursor", "invalid")).path("error").path("code").asInt());

            JsonNode opened = call(input, output, executor, 6, "open_emulator", Map.of());
            assertFalse(opened.path("isError").asBoolean());
            String id = JSON.readTree(opened.path("content").get(0).path("text").asText()).path("emulator_id").asText();
            assertFalse(id.isBlank());
            JsonNode missing = call(input, output, executor, 7, "get_status", Map.of());
            assertTrue(missing.path("isError").asBoolean());
            JsonNode invalid = call(input, output, executor, 8, "get_status", Map.of("emulator_id", "invalid"));
            assertTrue(invalid.path("isError").asBoolean());
            assertTrue(call(input, output, executor, 13, "get_status", Map.of("emulator_id", 123))
                    .path("isError").asBoolean());
            JsonNode status = call(input, output, executor, 9, "get_status", Map.of("emulator_id", id));
            assertEquals("complete", status.path("resultType").asText());
            assertFalse(status.path("isError").asBoolean());
            assertEquals("SPECTRUM48K", JSON.readTree(status.path("content").get(0).path("text").asText())
                    .path("model").asText());
            input.write(JSON.writeValueAsString(Map.of("jsonrpc", "2.0", "id", 11,
                    "method", "subscriptions/listen", "params",
                    Map.of("_meta", META, "notifications", Map.of("toolsListChanged", true)))));
            input.newLine();
            input.flush();
            JsonNode acknowledgement = JSON.readTree(executor.submit(output::readLine).get(25, TimeUnit.SECONDS));
            assertEquals("notifications/subscriptions/acknowledged", acknowledgement.path("method").asText());
            assertEquals(11, acknowledgement.path("params").path("_meta")
                    .path("io.modelcontextprotocol/subscriptionId").asInt());
            input.write("{\"jsonrpc\":\"2.0\",\"method\":\"notifications/cancelled\","
                    + "\"params\":{\"requestId\":11}}\n");
            input.flush();
            assertEquals("complete", request(input, output, executor, 12, "server/discover", Map.of("_meta", META))
                    .path("result").path("resultType").asText());
            input.close();
            assertTrue(process.waitFor(20, TimeUnit.SECONDS));
        } finally {
            process.destroyForcibly();
            process.waitFor(10, TimeUnit.SECONDS);
            executor.shutdownNow();
        }
    }

    private static JsonNode call(BufferedWriter input, BufferedReader output,
                                 java.util.concurrent.ExecutorService executor, int id,
                                 String name, Map<String, Object> args) throws Exception {
        return request(input, output, executor, id, "tools/call",
                Map.of("_meta", META, "name", name, "arguments", args)).path("result");
    }

    private static JsonNode request(BufferedWriter input, BufferedReader output,
                                    java.util.concurrent.ExecutorService executor, int id,
                                    String method, Map<String, Object> params) throws Exception {
        input.write(JSON.writeValueAsString(Map.of("jsonrpc", "2.0", "id", id, "method", method, "params", params)));
        input.newLine();
        input.flush();
        JsonNode response = JSON.readTree(executor.submit(output::readLine).get(25, TimeUnit.SECONDS));
        assertEquals(id, response.path("id").asInt(), response.toString());
        return response;
    }
}
