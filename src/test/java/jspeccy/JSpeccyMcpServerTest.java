package jspeccy;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.api.parallel.Isolated;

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
@Isolated("MCP subprocess lifecycle tests must not compete with other test JVMs")
class JSpeccyMcpServerTest {

    private static final Duration RESPONSE_TIMEOUT = Duration.ofSeconds(60);
    private static final ObjectMapper JSON = new ObjectMapper();

    @Test
    @DisplayName("Recognizes MCP command and profile options")
    void recognizesMcpCommandAndProfileOptions() {
        assertTrue(JSpeccyApplication.isMcpProfileActive(new String[]{"mcp"}));
        assertTrue(JSpeccyApplication.isMcpProfileActive(new String[]{"--mcp"}));
        assertTrue(JSpeccyApplication.isMcpProfileActive(
                new String[]{"--spring.profiles.active=development,mcp"}));
        assertTrue(JSpeccyApplication.isMcpProfileActive(
                new String[]{"--spring.profiles.active", "development,mcp"}));
    }

    @Test
    @DisplayName("Recognizes MCP system profile")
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
    @DisplayName("Stdio launch exchanges protocol messages and exits at end of input")
    void stdioLaunchExchangesProtocolMessagesAndExitsAtEndOfInput(@TempDir Path home) throws Exception {
        String classpath = System.getProperty(
                "surefire.test.class.path", System.getProperty("java.class.path"));
        String java = Path.of(System.getProperty("java.home"), "bin", "java").toString();
        Process process = new ProcessBuilder(
                java,
                "-Duser.home=" + home,
                "-D" + McpProcessRestart.SCOPE_PROPERTY + "=" + home,
                "-cp",
                classpath,
                JSpeccyApplication.class.getName(),
                "--mcp")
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
            assertEquals("1.1.0", initialize.path("result").path("serverInfo").path("version").asText());

            stdin.write("{\"jsonrpc\":\"2.0\",\"method\":\"notifications/initialized\",\"params\":{}}\n");
            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":2,\"method\":\"tools/list\",\"params\":{}}\n");
            stdin.flush();

            JsonNode tools = readJsonLine(stdout, readerExecutor);
            assertEquals(2, tools.path("id").asInt());
            JsonNode registeredTools = tools.path("result").path("tools");
            assertEquals(31, registeredTools.size());
            assertTrue(registeredTools.findValuesAsText("name").contains("invoke_subroutine"));
            assertTrue(registeredTools.findValuesAsText("name").contains("trace_memory_writes"));
            JsonNode loadTape = findTool(registeredTools, "load_tape");
            assertTrue(loadTape.path("inputSchema").path("properties").has("model"));
            assertTrue(!loadTape.path("inputSchema").path("required").toString().contains("model"));
            JsonNode loadSnapshot = findTool(registeredTools, "load_snapshot");
            assertTrue(loadSnapshot.path("inputSchema").path("properties").has("model"));
            assertTrue(!loadSnapshot.path("inputSchema").path("required").toString().contains("model"));
            assertNotNull(findTool(registeredTools, "start_time_machine_recording"));
            assertNotNull(findTool(registeredTools, "save_time_machine_recording"));
            assertNotNull(findTool(registeredTools, "load_time_machine_recording"));
            JsonNode getScreenImageTool = findTool(registeredTools, "get_screen_image");
            assertNotNull(getScreenImageTool);
            assertTrue(getScreenImageTool.path("inputSchema").path("properties").has("border_size"));
            assertTrue(!getScreenImageTool.path("inputSchema").path("required").toString().contains("border_size"));
            JsonNode getScreenTextTool = findTool(registeredTools, "get_screen_text");
            assertNotNull(getScreenTextTool);
            assertTrue(getScreenTextTool.path("inputSchema").path("properties").has("format"));
            assertTrue(!getScreenTextTool.path("inputSchema").path("required").toString().contains("format"));
            JsonNode invokeSubroutine = registeredTools.findValuesAsText("name").contains("invoke_subroutine")
                    ? findTool(registeredTools, "invoke_subroutine")
                    : null;
            assertNotNull(invokeSubroutine);
            assertTrue(invokeSubroutine.path("inputSchema").path("properties").has("trace_start"));
            assertTrue(!invokeSubroutine.path("inputSchema").path("required").toString().contains("trace_start"));
            assertTrue(!invokeSubroutine.path("inputSchema").path("required").toString().contains("trace_length"));
            assertEquals(1, invokeSubroutine.path("inputSchema").path("required").size());
            assertEquals("address", invokeSubroutine.path("inputSchema").path("required").get(0).asText());

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":4,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_status\",\"arguments\":{}}}\n");
            stdin.flush();

            JsonNode status = readJsonLine(stdout, readerExecutor);
            assertEquals(4, status.path("id").asInt());
            JsonNode emulatorStatus = JSON.readTree(
                    status.path("result").path("content").get(0).path("text").asText());
            assertTrue(emulatorStatus.path("paused").asBoolean());
            assertEquals("SPECTRUM48K", emulatorStatus.path("model").asText());

            String unusualPath = "/missing/\"line\nbreak.sna";
            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":35,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"load_snapshot\",\"arguments\":{\"file_path\":"
                    + JSON.writeValueAsString(unusualPath) + "}}}\n");
            stdin.flush();
            JsonNode badLoad = readJsonLine(stdout, readerExecutor).path("result");
            assertTrue(badLoad.path("isError").asBoolean());
            JsonNode badLoadText = JSON.readTree(badLoad.path("content").get(0).path("text").asText());
            assertEquals("File not found: " + unusualPath, badLoadText.path("error").asText());

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":36,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"invoke_subroutine\",\"arguments\":{\"address\":\"invalid\"}}}\n");
            stdin.flush();
            JsonNode badCall = readJsonLine(stdout, readerExecutor).path("result");
            assertTrue(badCall.path("isError").asBoolean());
            JsonNode badCallText = JSON.readTree(badCall.path("content").get(0).path("text").asText());
            assertTrue(badCallText.path("error").asText().contains("invalid address"));

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":28,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_screen_text\",\"arguments\":{\"format\":\"text\"}}}\n");
            stdin.flush();
            JsonNode compactText = JSON.readTree(
                    readJsonLine(stdout, readerExecutor).path("result").path("content").get(0).path("text").asText());
            assertEquals(24, compactText.path("lines").size());
            assertEquals(32, compactText.path("lines").get(0).asText().length());

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":29,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_cpu_state\",\"arguments\":{}}}\n");
            stdin.flush();
            JsonNode cpu = JSON.readTree(
                    readJsonLine(stdout, readerExecutor).path("result").path("content").get(0).path("text").asText());
            String pc = cpu.path("pc").asText();
            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":30,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"set_breakpoint\",\"arguments\":{\"address\":\"" + pc + "\"}}}\n");
            stdin.flush();
            assertEquals(30, readJsonLine(stdout, readerExecutor).path("id").asInt());
            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":31,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"advance_frames\",\"arguments\":{\"frames\":\"100\"}}}\n");
            stdin.flush();
            JsonNode stopped = JSON.readTree(
                    readJsonLine(stdout, readerExecutor).path("result").path("content").get(0).path("text").asText());
            assertEquals("paused", stopped.path("stopped").asText(), stopped.toString());
            assertTrue(stopped.path("frames").asInt() < 100, stopped.toString());
            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":33,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_cpu_state\",\"arguments\":{}}}\n");
            stdin.flush();
            JsonNode pausedCpu = JSON.readTree(
                    readJsonLine(stdout, readerExecutor).path("result").path("content").get(0).path("text").asText());
            assertEquals(pc, pausedCpu.path("pc").asText());
            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":34,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_breakpoint_hit\",\"arguments\":{}}}\n");
            stdin.flush();
            JsonNode hit = JSON.readTree(
                    readJsonLine(stdout, readerExecutor).path("result").path("content").get(0).path("text").asText());
            assertTrue(hit.path("hit").asBoolean());
            assertEquals(pc, hit.path("address").asText());
            assertEquals(pausedCpu.path("r").asText(), hit.path("r").asText());
            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":32,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"clear_breakpoint\",\"arguments\":{\"address\":\"" + pc + "\"}}}\n");
            stdin.flush();
            assertEquals(32, readJsonLine(stdout, readerExecutor).path("id").asInt());

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":6,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_screen_image\",\"arguments\":{}}}\n");
            stdin.flush();
            JsonNode frameImage = readJsonLine(stdout, readerExecutor);
            JsonNode frameImageResult = JSON.readTree(
                    frameImage.path("result").path("content").get(0).path("text").asText());
            byte[] framePng = Base64.getDecoder().decode(frameImageResult.path("data").asText());
            var frameCapture = ImageIO.read(new ByteArrayInputStream(framePng));
            assertNotNull(frameCapture, "MCP should return an emulator frame");
            assertEquals(256, frameCapture.getWidth());
            assertEquals(192, frameCapture.getHeight());

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":7,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_screen_image\",\"arguments\":{\"border_size\":\"standard\"}}}\n");
            stdin.flush();
            JsonNode standardBorder = readJsonLine(stdout, readerExecutor);
            JsonNode standardBorderResult = JSON.readTree(
                    standardBorder.path("result").path("content").get(0).path("text").asText());
            var standardBorderImage = ImageIO.read(new ByteArrayInputStream(
                    Base64.getDecoder().decode(standardBorderResult.path("data").asText())));
            assertNotNull(standardBorderImage);
            assertEquals(320, standardBorderImage.getWidth());
            assertEquals(240, standardBorderImage.getHeight());

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":8,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_screen_image\",\"arguments\":{\"border_size\":\"full\"}}}\n");
            stdin.flush();
            JsonNode fullBorder = readJsonLine(stdout, readerExecutor);
            JsonNode fullBorderResult = JSON.readTree(
                    fullBorder.path("result").path("content").get(0).path("text").asText());
            var fullBorderImage = ImageIO.read(new ByteArrayInputStream(
                    Base64.getDecoder().decode(fullBorderResult.path("data").asText())));
            assertNotNull(fullBorderImage);
            assertEquals(352, fullBorderImage.getWidth());
            assertEquals(296, fullBorderImage.getHeight());

            stdin.write("{\"jsonrpc\":\"2.0\",\"id\":9,\"method\":\"tools/call\","
                    + "\"params\":{\"name\":\"get_screen_image\",\"arguments\":{\"border_size\":\"huge\"}}}\n");
            stdin.flush();
            JsonNode hugeBorder = readJsonLine(stdout, readerExecutor);
            JsonNode hugeBorderResult = JSON.readTree(
                    hugeBorder.path("result").path("content").get(0).path("text").asText());
            var hugeBorderImage = ImageIO.read(new ByteArrayInputStream(
                    Base64.getDecoder().decode(hugeBorderResult.path("data").asText())));
            assertNotNull(hugeBorderImage);
            assertEquals(384, hugeBorderImage.getWidth());
            assertEquals(304, hugeBorderImage.getHeight());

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
            assertEquals(256, capturedImage.getWidth());
            assertEquals(192, capturedImage.getHeight());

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
            assertTrue(process.waitFor(20, TimeUnit.SECONDS),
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