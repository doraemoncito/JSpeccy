package jspeccy;

import io.modelcontextprotocol.server.McpServer;
import io.modelcontextprotocol.server.McpSyncServerExchange;
import io.modelcontextprotocol.spec.McpSchema;
import mcp.JSpeccyMcpTools;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.Map;
import java.util.concurrent.atomic.AtomicReference;
import java.util.function.BiFunction;
import java.util.stream.IntStream;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.doAnswer;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

class McpToolUsageTest {
    @Test
    @DisplayName("Tool handler counts successful and failed calls")
    void toolHandlerCountsSuccessfulAndFailedCalls() throws Exception {
        JSpeccyMcpTools tools = mock(JSpeccyMcpTools.class);
        when(tools.getStatus()).thenReturn("{\"paused\":true}", "{\"error\":\"failed\"}");
        JSpeccyMcpCommand command = new JSpeccyMcpCommand(null, tools);
        McpServer.SyncSpecification<?> spec = mock(McpServer.SyncSpecification.class);
        AtomicReference<BiFunction<McpSyncServerExchange, McpSchema.CallToolRequest,
                McpSchema.CallToolResult>> handler = new AtomicReference<>();
        doAnswer(invocation -> {
            handler.set(invocation.getArgument(1));
            return spec;
        }).when(spec).toolCall(any(McpSchema.Tool.class), any());

        var register = JSpeccyMcpCommand.class.getDeclaredMethod("registerTool",
                McpServer.SyncSpecification.class, String.class, String.class, String[].class);
        register.setAccessible(true);
        register.invoke(command, spec, "get_status", "status", new String[0]);
        var request = McpSchema.CallToolRequest.builder("get_status").arguments(Map.of()).build();
        assertFalse(handler.get().apply(null, request).isError());
        assertTrue(handler.get().apply(null, request).isError());

        var field = JSpeccyMcpCommand.class.getDeclaredField("toolUsage");
        field.setAccessible(true);
        assertEquals(Map.of("get_status", 2L), ((McpToolUsage) field.get(command)).snapshot());
    }

    @Test
    @DisplayName("Counts concurrent calls without losing updates")
    void countsConcurrentCallsWithoutLosingUpdates() {
        McpToolUsage usage = new McpToolUsage();
        usage.register("get_status");
        IntStream.range(0, 10_000).parallel().forEach(i -> usage.record("get_status"));
        assertEquals(10_000L, usage.snapshot().get("get_status"));
    }
}
