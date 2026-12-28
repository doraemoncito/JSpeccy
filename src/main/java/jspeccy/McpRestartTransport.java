package jspeccy;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.SequenceInputStream;
import java.nio.charset.StandardCharsets;

/** Re-establishes the server-side MCP handshake after an in-place process restart. */
final class McpRestartTransport {
    private static final ObjectMapper JSON = new ObjectMapper();
    private static final String INTERNAL_ID = "__jspeccy_restart_init__";
    private static final int MAX_REQUEST_SIZE = 65536;
    private volatile String protocolVersion;

    InputStream input(InputStream source) {
        String version = System.getProperty(McpProcessRestart.PROPERTY);
        if (version != null && version.matches("[0-9-]{1,32}")) {
            protocolVersion = version;
            String prefix = "{\"jsonrpc\":\"2.0\",\"id\":\"" + INTERNAL_ID
                    + "\",\"method\":\"initialize\",\"params\":{\"protocolVersion\":\"" + version
                    + "\",\"capabilities\":{},\"clientInfo\":{\"name\":\"jspeccy-restart\","
                    + "\"version\":\"1\"}}}\n"
                    + "{\"jsonrpc\":\"2.0\",\"method\":\"notifications/initialized\",\"params\":{}}\n";
            source = new SequenceInputStream(
                    new ByteArrayInputStream(prefix.getBytes(StandardCharsets.UTF_8)), source);
        }
        return new FilterInputStream(source) {
            private final ByteArrayOutputStream line = new ByteArrayOutputStream();
            private boolean overflow;

            @Override
            public int read() throws IOException {
                int value = in.read();
                if (value >= 0) {
                    observe(value);
                }
                return value;
            }

            @Override
            public int read(byte[] bytes, int offset, int length) throws IOException {
                int count = in.read(bytes, offset, length);
                for (int i = 0; i < count; i++) {
                    observe(bytes[offset + i] & 0xff);
                }
                return count;
            }

            private void observe(int value) {
                if (protocolVersion != null) {
                    return;
                }
                if (value == '\n') {
                    if (!overflow) {
                        try {
                            JsonNode message = JSON.readTree(line.toByteArray());
                            if (message != null && "initialize".equals(message.path("method").asText())) {
                                String version = message.path("params").path("protocolVersion").asText();
                                if (version.matches("[0-9-]{1,32}")) {
                                    protocolVersion = version;
                                }
                            }
                        } catch (IOException ignored) {
                            // The MCP transport handles malformed requests.
                        }
                    }
                    line.reset();
                    overflow = false;
                } else if (line.size() < MAX_REQUEST_SIZE) {
                    line.write(value);
                } else {
                    overflow = true;
                }
            }
        };
    }

    OutputStream output(OutputStream target) {
        String version = System.getProperty(McpProcessRestart.PROPERTY);
        if (version == null || !version.matches("[0-9-]{1,32}")) {
            return target;
        }
        return new OutputStream() {
            private final ByteArrayOutputStream line = new ByteArrayOutputStream();
            private boolean handshakePending = true;

            @Override
            public synchronized void write(int value) throws IOException {
                if (!handshakePending) {
                    target.write(value);
                    return;
                }
                line.write(value);
                if (value == '\n') {
                    byte[] message = line.toByteArray();
                    line.reset();
                    boolean internal = false;
                    if (message.length < MAX_REQUEST_SIZE) {
                        try {
                            JsonNode json = JSON.readTree(message);
                            internal = json != null && INTERNAL_ID.equals(json.path("id").asText());
                        } catch (IOException ignored) {
                            // Forward non-JSON output unchanged.
                        }
                    }
                    if (!internal) {
                        target.write(message);
                    } else {
                        handshakePending = false;
                    }
                }
            }

            @Override
            public synchronized void write(byte[] bytes, int offset, int length) throws IOException {
                if (!handshakePending) {
                    target.write(bytes, offset, length);
                    return;
                }
                for (int i = 0; i < length; i++) {
                    write(bytes[offset + i] & 0xff);
                }
            }

            @Override
            public synchronized void flush() throws IOException {
                target.flush();
            }
        };
    }

    String protocolVersion() {
        return protocolVersion;
    }
}
