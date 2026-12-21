package jspeccy;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import io.modelcontextprotocol.modern.McpSchema;
import io.modelcontextprotocol.modern.server.McpRequestContext;
import io.modelcontextprotocol.modern.server.McpSyncResponse;
import io.modelcontextprotocol.modern.server.feature.McpSyncTool;
import io.modelcontextprotocol.modern.server.feature.McpSyncToolRepository;
import io.modelcontextprotocol.modern.server.feature.ToolsPage;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.function.BiFunction;

/** Modern tools explicitly identify the emulator shared by calls. */
final class McpModernTools implements McpSyncToolRepository {
    private static final ObjectMapper JSON = new ObjectMapper();
    private final String emulatorId = UUID.randomUUID().toString();
    private final Map<String, McpSyncTool> tools = new LinkedHashMap<>();

    McpModernTools(List<JSpeccyMcpCommand.ToolDefinition> definitions, McpToolUsage usage,
                   BiFunction<String, Map<String, Object>, String> invoke) {
        var open = McpSchema.Tool.builder("open_emulator", Map.of("type", "object", "properties", Map.of()))
                .description("Returns the identifier of this server's emulator. Pass it as emulator_id to every other tool.")
                .build();
        usage.register("open_emulator");
        tools.put(open.name(), McpSyncTool.of(open, (ctx, request) -> {
            usage.record(open.name());
            return result("{\"emulator_id\":\"" + emulatorId + "\"}");
        }));
        for (var definition : definitions) {
            Map<String, Object> schema = new LinkedHashMap<>(definition.schema());
            @SuppressWarnings("unchecked")
            var existing = (Map<String, Object>) schema.get("properties");
            Map<String, Object> properties = new LinkedHashMap<>(existing);
            properties.put("emulator_id", Map.of("type", "string", "description", "Identifier returned by open_emulator"));
            schema.put("properties", properties);
            @SuppressWarnings("unchecked")
            var required = (List<String>) schema.getOrDefault("required", List.of());
            List<String> allRequired = new ArrayList<>(required);
            allRequired.add("emulator_id");
            schema.put("required", allRequired);
            var tool = McpSchema.Tool.builder(definition.name(), schema)
                    .description(definition.description()).build();
            tools.put(tool.name(), McpSyncTool.of(tool, (ctx, request) -> {
                if (!emulatorId.equals(request.arguments().get("emulator_id"))) {
                    usage.record(tool.name());
                    return result("{\"error\":\"Unknown emulator_id; call open_emulator\"}");
                }
                return result(invoke.apply(tool.name(), request.arguments()));
            }));
        }
    }

    private static McpSyncResponse<McpSchema.CallToolOutcome> result(String text) {
        boolean error;
        try {
            JsonNode json = JSON.readTree(text);
            error = json.has("error") || (json.has("success") && json.path("success").isBoolean()
                    && !json.path("success").asBoolean());
        } catch (Exception e) {
            text = "{\"error\":\"Invalid tool response\"}";
            error = true;
        }
        return McpSyncResponse.result(McpSchema.CallToolResult.builder()
                .addContent(McpSchema.TextContent.builder(text).build()).isError(error).build());
    }

    @Override
    public ToolsPage list(McpRequestContext context, String cursor) {
        if (cursor != null) {
            throw io.modelcontextprotocol.modern.McpException.invalidParams("Invalid cursor");
        }
        return ToolsPage.of(tools.values().stream().map(McpSyncTool::definition).toList());
    }

    @Override
    public McpSyncTool find(McpRequestContext context, String name) {
        return tools.get(name);
    }
}
