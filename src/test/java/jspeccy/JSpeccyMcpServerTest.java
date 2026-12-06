package jspeccy;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Test;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.ByteArrayInputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.time.Duration;
import java.util.Base64;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;

import javax.imageio.ImageIO;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

/** Process-level coverage for MCP profile selection, stdio protocol behavior, and emulator tools. */
class JSpeccyMcpServerTest {

    private static final Duration RESPONSE_TIMEOUT = Duration.ofSeconds(60);
    private static final ObjectMapper JSON = new ObjectMapper();

    @Test
    void recognizesMcpCommandAndProfileOptions() {
        assertTrue(JSpeccyApplication.isMcpProfileActive(new String[]{"mcp"}));
        assertTrue(JSpeccyApplication.isMcpProfileActive(new String[]{"--mcp"}));
        assertTrue(JSpeccyApplication.isMcpProfileActive(
                new String[]{"--spring.profiles.active=development,mcp"}));
        assertTrue(JSpeccyApplication.isMcpProfileActive(
                new String[]{"--spring.profiles.active", "development,mcp"}));
    }

    @Test
    void recognizesMcpSystemProfile() {
        String previousProfile = System.getProperty("spring.profiles.active");
        try {
            System.setProperty("spring.profiles.active", "development,mcp");
            assertTrue(JSpeccyApplication.isMcpProfileActive(new String[0]));
        } finally {
            if (previousProfile == null) {
                System.clearProperty("spring.profiles.active");
            } else {
                System.setProperty("spring.profiles.active", previousProfile);
            }
        }
    }

    /** Verifies the MCP server handles real requests and exits when its client closes stdin. */
    @Test
    void stdioLaunchExchangesProtocolMessagesAndExitsAtEndOfInput() throws Exception {
        String classpath = System.getProperty(
                "surefire.test.class.path", System.getProperty("java.class.path"));
        String java = Path.of(System.getProperty("java.home"), "bin", "java").toString();
        Process process = new ProcessBuilder(
                java,
                "-cp",
                classpath,
                JSpeccyApplication.class.getName(),
                "mcp")
                .redirectError(ProcessBuilder.Redirect.DISCARD)
                .start();
        ExecutorService readerExecutor = Executors.newSingleThreadExecutor();

        try (BufferedReader stdout = new BufferedReader(
                     new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8));
             BufferedWriter stdin = new BufferedWriter(
                     new OutputStreamWriter(process.getOutputStream(), StandardCharsets.UTF_8))) {
            // Negotiate the JSON-RPC session and confirm that all tool registrations are visible.
            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"initialize\","
                    + "\"params\":{\"protocolVersion\":\"2025-03-26\",\"capabilities\":{},"
                    + "\"clientInfo\":{\"name\":\"test-client\",\"version\":\"1.0\"}}}\n");
            stdin.flush();

            JsonNode initialize = readJsonLine(stdout, readerExecutor);
            assertEquals(1, initialize.path("id").asInt());
            assertEquals(
                    "jspeccy-mcp",
                    initialize.path("result").path("serverInfo").path("name").asText());

            stdin.write("{\"jsonrpc\":\"2.0\",\"method\":\"notifications/initialized\",\"params\":{}}\n");
            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":2,\"method\":\"tools/list\",\"params\":{}}\n");
            stdin.flush();

            JsonNode tools = readJsonLine(stdout, readerExecutor);
            assertEquals(2, tools.path("id").asInt());
            JsonNode registeredTools = tools.path("result").path("tools");
            assertEquals(28, registeredTools.size());
            assertTrue(registeredTools.findValuesAsText("name").contains("invoke_subroutine"));
            assertTrue(registeredTools.findValuesAsText("name").contains("trace_memory_writes"));
            JsonNode invokeSubroutine = registeredTools.findValuesAsText("name").contains("invoke_subroutine")
                    ? findTool(registeredTools, "invoke_subroutine")
                    : null;
            assertNotNull(invokeSubroutine);
            assertTrue(invokeSubroutine.path("inputSchema").path("properties").has("trace_start"));
            assertTrue(!invokeSubroutine.path("inputSchema").path("required").toString().contains("trace_start"));
            assertTrue(!invokeSubroutine.path("inputSchema").path("required").toString().contains("trace_length"));

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":4,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_status\",\"arguments\":{}}}\n");
            stdin.flush();

            JsonNode status = readJsonLine(stdout, readerExecutor);
            assertEquals(4, status.path("id").asInt());
            JsonNode emulatorStatus = JSON.readTree(
                    status.path("result").path("content").get(0).path("text").asText());
            assertTrue(emulatorStatus.path("paused").asBoolean());
            assertEquals("SPECTRUM48K", emulatorStatus.path("model").asText());

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":6,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_screen_image\",\"arguments\":{}}}\n");
            stdin.flush();
            JsonNode frameImage = readJsonLine(stdout, readerExecutor);
            JsonNode frameImageResult = JSON.readTree(
                    frameImage.path("result").path("content").get(0).path("text").asText());
            byte[] framePng = Base64.getDecoder().decode(frameImageResult.path("data").asText());
            var frameCapture = ImageIO.read(new ByteArrayInputStream(framePng));
            assertNotNull(frameCapture, "MCP should return an emulator frame");

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":23,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"press_key\",\"arguments\":{\"key\":\"RIGHT\",\"frames\":\"1\"}}}\n");
            stdin.flush();
            JsonNode keyPress = readJsonLine(stdout, readerExecutor);
            assertEquals(23, keyPress.path("id").asInt());
            JsonNode keyPressResult = JSON.readTree(
                    keyPress.path("result").path("content").get(0).path("text").asText());
            assertTrue(keyPressResult.path("success").asBoolean(), keyPressResult.toString());

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":24,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_screen_image\",\"arguments\":{}}}\n");
            stdin.flush();

            JsonNode image = readJsonLine(stdout, readerExecutor);
            assertEquals(24, image.path("id").asInt());
            JsonNode imageResult = JSON.readTree(
                    image.path("result").path("content").get(0).path("text").asText());
            assertTrue(imageResult.path("success").asBoolean(), imageResult.toString());
            assertEquals("png", imageResult.path("format").asText());
            byte[] png = Base64.getDecoder().decode(imageResult.path("data").asText());
            var capturedImage = ImageIO.read(new ByteArrayInputStream(png));
            assertNotNull(capturedImage, "MCP should return a decodable PNG image");
            assertEquals(320, capturedImage.getWidth());
            assertEquals(240, capturedImage.getHeight());

            // Starting and pausing through MCP must advance the emulated frame counter.
            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":25,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"start\",\"arguments\":{}}}\n");
            stdin.flush();
            assertEquals(25, readJsonLine(stdout, readerExecutor).path("id").asInt());
            Thread.sleep(1000);

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":26,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"pause\",\"arguments\":{}}}\n");
            stdin.flush();
            assertEquals(26, readJsonLine(stdout, readerExecutor).path("id").asInt());

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":27,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_status\",\"arguments\":{}}}\n");
            stdin.flush();
            JsonNode runningStatus = JSON.readTree(
                    readJsonLine(stdout, readerExecutor).path("result").path("content").get(0).path("text").asText());
            assertTrue(runningStatus.path("frames").asLong() > emulatorStatus.path("frames").asLong());

            // EOF is the server's shutdown signal; the process must exit without a forced kill.
            stdin.close();
            assertTrue(process.waitFor(5, TimeUnit.SECONDS),
                    "MCP process should exit when its stdio input closes");
        } finally {
            process.destroyForcibly();
            process.waitFor(5, TimeUnit.SECONDS);
            readerExecutor.shutdownNow();
        }
    }

    /** Reads one asynchronous server response with a bounded timeout to prevent a hung test. */
    private JsonNode readJsonLine(BufferedReader stdout, ExecutorService executor) throws Exception {
        Future<String> line = executor.submit(stdout::readLine);
        String response = line.get(RESPONSE_TIMEOUT.toSeconds(), TimeUnit.SECONDS);
        assertNotNull(response, "MCP server should return a JSON-RPC response on stdout");
        return JSON.readTree(response);
    }

    private JsonNode findTool(JsonNode tools, String name) {
        for (JsonNode tool : tools) {
            if (name.equals(tool.path("name").asText())) {
                return tool;
            }
        }
        return null;
    }
}