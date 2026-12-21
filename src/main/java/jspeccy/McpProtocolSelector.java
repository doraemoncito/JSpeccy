package jspeccy;

import com.fasterxml.jackson.databind.ObjectMapper;

import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.SequenceInputStream;

/** Selects the legacy handshake or modern per-request protocol from the first message. */
final class McpProtocolSelector {
    private static final int MAX_FIRST_MESSAGE = 16 * 1024 * 1024;
    private static final ObjectMapper JSON = new ObjectMapper();

    record Selection(boolean legacy, InputStream input) {}

    static Selection select(InputStream source) throws IOException {
        BufferedInputStream buffered = new BufferedInputStream(source);
        ByteArrayOutputStream prefix = new ByteArrayOutputStream();
        int value;
        int lineStart = 0;
        boolean legacy = false;
        boolean blank = true;
        while (prefix.size() < MAX_FIRST_MESSAGE && (value = buffered.read()) != -1) {
            prefix.write(value);
            if (value == '\n') {
                if (!blank) {
                    break;
                }
                lineStart = prefix.size();
            } else if (value != ' ' && value != '\t' && value != '\r') {
                blank = false;
            }
        }
        byte[] first = prefix.toByteArray();
        try {
            var message = JSON.readTree(new ByteArrayInputStream(first, lineStart, first.length - lineStart));
            legacy = message != null && "initialize".equals(message.path("method").asText())
                    && !message.path("params").path("_meta").has("io.modelcontextprotocol/protocolVersion");
        } catch (IOException ignored) {
            // Let the selected transport report malformed JSON.
        }
        return new Selection(legacy, new SequenceInputStream(new ByteArrayInputStream(first), buffered));
    }

    private McpProtocolSelector() {}
}
