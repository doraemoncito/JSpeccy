package jspeccy;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.nio.charset.StandardCharsets;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class McpRestartTransportTest {
    @Test
    @DisplayName("Observes initialize across partial reads")
    void observesInitializeAcrossPartialReads() throws Exception {
        String old = System.clearProperty(McpProcessRestart.PROPERTY);
        try {
            String request = "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"initialize\","
                    + "\"params\":{\"protocolVersion\":\"2025-03-26\"}}\n";
            McpRestartTransport transport = new McpRestartTransport();
            var input = transport.input(new ByteArrayInputStream(request.getBytes(StandardCharsets.UTF_8)));
            byte[] buffer = new byte[7];
            while (input.read(buffer) != -1) {
                // Consume deliberately small chunks.
            }
            assertEquals("2025-03-26", transport.protocolVersion());
        } finally {
            restoreProperty(old);
        }
    }

    @Test
    @DisplayName("Replays handshake and suppresses only internal reply")
    void replaysHandshakeAndSuppressesOnlyInternalReply() throws Exception {
        String old = System.setProperty(McpProcessRestart.PROPERTY, "2025-03-26");
        try {
            McpRestartTransport transport = new McpRestartTransport();
            var input = transport.input(new ByteArrayInputStream("client\n".getBytes(StandardCharsets.UTF_8)));
            String replay = new String(input.readAllBytes(), StandardCharsets.UTF_8);
            assertTrue(replay.contains("\"method\":\"initialize\""));
            assertTrue(replay.contains("\"method\":\"notifications/initialized\""));
            assertTrue(replay.endsWith("client\n"));

            var target = new ByteArrayOutputStream();
            var output = transport.output(target);
            String normal = "{\"jsonrpc\":\"2.0\",\"id\":7,\"result\":{}}\n";
            String internal = "{\"jsonrpc\":\"2.0\",\"id\":\"__jspeccy_restart_init__\",\"result\":{}}\n";
            output.write((normal + internal + normal).getBytes(StandardCharsets.UTF_8));
            output.flush();
            assertEquals(normal + normal, target.toString(StandardCharsets.UTF_8));
        } finally {
            restoreProperty(old);
        }
    }

    private static void restoreProperty(String value) {
        if (value == null) {
            System.clearProperty(McpProcessRestart.PROPERTY);
        } else {
            System.setProperty(McpProcessRestart.PROPERTY, value);
        }
    }
}
