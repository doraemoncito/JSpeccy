package jspeccy;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.TextNode;
import io.modelcontextprotocol.json.McpJsonDefaults;
import io.modelcontextprotocol.server.McpServer;
import io.modelcontextprotocol.server.McpSyncServer;
import io.modelcontextprotocol.server.transport.StdioServerTransportProvider;
import io.modelcontextprotocol.spec.McpSchema;
import lombok.extern.slf4j.Slf4j;
import mcp.JSpeccyMcpTools;
import machine.Spectrum;
import org.jspecify.annotations.NonNull;
import picocli.CommandLine;

import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CountDownLatch;

/**
 * Picocli subcommand for MCP (Model Context Protocol) mode.
 * Starts an MCP stdio server that allows AI assistants to interact
 * with the ZX Spectrum emulator.
 * <p>
 * This bean is created by {@link mcp.JSpeccyMcpConfiguration} when the "mcp" profile is active.
 * It does not create or display the emulator GUI.
 */
@CommandLine.Command(
        name = "mcp",
        description = "Start MCP stdio server for AI assistant integration",
        mixinStandardHelpOptions = true
)
@Slf4j
public class JSpeccyMcpCommand implements Runnable {

    private static final ObjectMapper JSON = new ObjectMapper();
    private static final String SERVER_VERSION = "1.1.0";
    private final JSpeccyMcpTools tools;
    private final McpToolUsage toolUsage = new McpToolUsage();
    private final List<ToolDefinition> definitions = new ArrayList<>();

    record ToolDefinition(String name, String description, Map<String, Object> schema) {}

    /**
     * Creates the MCP command with the tool service registered by the active Spring profile.
     *
     * @param spectrum emulator instance kept alive by the headless configuration
     * @param tools operations exposed through MCP
     */
    public JSpeccyMcpCommand(Spectrum spectrum, JSpeccyMcpTools tools) {
        this.tools = tools;
    }

    /** Starts the MCP transport, registers emulator tools, and waits for client input to close. */
    @Override
    public void run() {
        log.info("Starting MCP stdio server for JSpeccy ZX Spectrum emulator");
        McpServerRegistry.register();

        CountDownLatch inputClosed = new CountDownLatch(1);
        McpRestartTransport restartTransport = new McpRestartTransport();
        // Detect stdin EOF independently of protocol parsing so the server closes with its client.
        InputStream input = new FilterInputStream(restartTransport.input(System.in)) {
            @Override
            public int read() throws IOException {
                int value = super.read();
                if (value == -1) {
                    inputClosed.countDown();
                }
                return value;
            }

            @Override
            public int read(byte @NonNull [] bytes, int offset, int length) throws IOException {
                int count = super.read(bytes, offset, length);
                if (count == -1) {
                    inputClosed.countDown();
                }
                return count;
            }
        };
        StdioServerTransportProvider transport = new StdioServerTransportProvider(
                McpJsonDefaults.getMapper(), input, restartTransport.output(System.out));

        var spec = McpServer.sync(transport)
                .serverInfo("jspeccy-mcp", SERVER_VERSION)
                .capabilities(McpSchema.ServerCapabilities.builder()
                        .tools(true)
                        .build());

        // Register all tools using toolCall (public API)
        registerTool(spec, "get_cpu_state",
                "Returns the current Z80 CPU register values (PC, SP, HL, DE, BC, AF, IX, IY, I, R, flags, interrupt modes, and Spectrum model)");
        registerTool(spec, "read_memory",
                "Reads bytes from ZX Spectrum memory. Returns hex dump of the specified range.",
                "address", "Start address (decimal or hex with 0x prefix)",
                "length", "Number of bytes to read (1-256)");
        registerTool(spec, "write_memory",
                "Writes bytes to ZX Spectrum memory. Data is a hex string (e.g., 'DEADBEEF').",
                "address", "Start address (decimal or hex with 0x prefix)",
                "data", "Hex string of bytes to write");
        registerTool(spec, "load_snapshot",
                "Loads a ZX Spectrum snapshot (.sna, .z80, .szx, .sp) or RZX Time Machine recording. An embedded snapshot selects its machine model automatically; an optional model overrides it.",
                "file_path", "Path to the snapshot or RZX file",
                "?model", "Optional hardware model override, e.g. SPECTRUM128K");
        registerTool(spec, "save_snapshot",
                "Saves the current emulator state as a snapshot file. Use .sna for standard format.",
                "file_path", "Path for the saved snapshot file (e.g., 'state.sna')");
        registerTool(spec, "start_time_machine_recording",
                "Starts capturing RZX-compatible Time Machine input events and instruction-fetch counts.");
        registerTool(spec, "save_time_machine_recording",
                "Stops the current Time Machine recording and saves it as a local .rzx file.",
                "file_path", "Path for the RZX recording file");
        registerTool(spec, "load_time_machine_recording",
                "Loads and starts replay of a local RZX Time Machine recording. An embedded snapshot selects its machine model automatically; an optional model overrides it.",
                "file_path", "Path to the local .rzx recording",
                "?model", "Optional hardware model override, e.g. SPECTRUM128K");
        registerTool(spec, "load_tape",
                "Loads a .tap or .tzx tape and starts accelerated ROM auto-loading; other supported formats are inserted without auto-load. Optionally select a model for 128K tapes.",
                "file_path", "Path to the tape image file",
                "?model", "Optional hardware model, e.g. SPECTRUM128K; defaults to the current model");
        registerTool(spec, "play_tape",
                "Starts playing the currently loaded tape. Auto-starts emulation if paused.");
        registerTool(spec, "stop_tape",
                "Stops tape playback.");
        registerTool(spec, "insert_rom",
                "Inserts an IF2 ROM cartridge (game cartridge for 128K/+2/+3 models).",
                "file_path", "Path to the ROM file");
        registerTool(spec, "eject_rom",
                "Ejects the currently inserted IF2 ROM cartridge.");
        registerTool(spec, "is_rom_inserted",
                "Checks whether an IF2 ROM cartridge is currently inserted.");
        registerTool(spec, "start",
                "Starts (resumes) emulation.");
        registerTool(spec, "pause",
                "Pauses emulation.");
        registerTool(spec, "reset",
                "Resets the ZX Spectrum (soft reset). Stops emulation first.");
        registerTool(spec, "step",
                "Executes a single frame of emulation. Useful for step-by-step debugging.");
        registerTool(spec, "press_key",
                "Holds up to four Spectrum keys for approximately 1-10000 frames, then releases them and advances five release frames. Reports a pause.",
                "key", "Arrow direction, SPACE, ENTER, SHIFT, SYMBOL, a letter/digit, or a + separated chord such as C+V",
                "frames", "Number of frames to hold the key (1-10000)");
        registerTool(spec, "trace_screen_writes",
                "Traces screen-writing Z80 instructions during a key press or no-key frame advancement.",
                "key", "Arrow direction, SPACE, ENTER, a letter/digit, or NONE for no key",
                "frames", "Number of frames to hold the key (1-10000)");
        registerTool(spec, "advance_frames",
                "Advances emulation without input for approximately 1-10000 frames, reporting a pause and preserving the initial paused state.",
                "frames", "Number of frames to advance (1-10000)");
        registerTool(spec, "get_status",
                "Gets the current emulator state (paused/running, model, tape status, frame count).");
        registerTool(spec, "set_breakpoint",
                "Sets a CPU breakpoint at the given address. Emulation pauses when PC reaches this address.",
                "address", "Address to break on (decimal or hex with 0x prefix)");
        registerTool(spec, "clear_breakpoint",
                "Clears a breakpoint at the given address.",
                "address", "Address to clear breakpoint from (decimal or hex with 0x prefix)");
        registerTool(spec, "get_breakpoint_hit",
                "Returns the address and register values captured when the configured breakpoint was hit.");
        registerTool(spec, "invoke_subroutine",
                "Runs a Z80 routine while emulation is paused, stopping on RET to a temporary sentinel or at the instruction limit. Returns reads and writes within the selected memory range (default: screen memory), grouped by instruction address. Blank register overrides keep their current values; stack_args is a comma-separated list of 16-bit words.",
                "address", "Routine entry address (decimal or hex)",
                "?af", "Optional AF register value (blank preserves current value)",
                "?bc", "Optional BC register value (blank preserves current value)",
                "?de", "Optional DE register value (blank preserves current value)",
                "?hl", "Optional HL register value (blank preserves current value)",
                "?ix", "Optional IX register value (blank preserves current value)",
                "?iy", "Optional IY register value (blank preserves current value)",
                "?sp", "Optional entry SP value (blank preserves current value)",
                "?stack_args", "Optional comma-separated 16-bit words placed after the temporary return address",
                "?max_instructions", "Maximum instructions to execute (1-100000; default 100000)",
                "?trace_start", "Optional memory trace start address (default 0x4000)",
                "?trace_length", "Optional memory trace length (1-8192 bytes; default 6912)");
        registerTool(spec, "set_model",
                "Changes the ZX Spectrum hardware model. Valid values: SPECTRUM48K, SPECTRUM128K, SPECTRUM16K, SPECTRUMPLUS3.",
                "model", "Hardware model name");
        registerTool(spec, "get_screen_text",
                "Returns screen content as attributed cells (default) or compact text lines.",
                "?format", "Output format: cells (default) or text");
        registerTool(spec, "get_screen_image",
                "Captures the current screen as a base64-encoded PNG image. Border modes: none (default), standard, full, or huge; numeric aliases 0-3 are also accepted.",
                "?border_size", "Requested border mode (none, standard, full, huge, or 0-3; defaults to none)");
        registerTool(spec, "trace_memory_reads",
                "Traces which Z80 instruction addresses read from a memory range during bounded emulation.",
                "key", "Arrow direction, SPACE, ENTER, letter/digit, or NONE for no key",
                "frames", "Number of frames to hold or advance (1-10000)",
                "address", "Start address to trace (decimal or hex with 0x prefix)",
                "length", "Memory range length (1-8192 bytes)");
        registerTool(spec, "trace_memory_writes",
                "Traces which Z80 instruction addresses write to a memory range during bounded emulation.",
                "key", "Arrow direction, SPACE, ENTER, letter/digit, or NONE for no key",
                "frames", "Number of frames to hold or advance (1-10000)",
                "address", "Start address to trace (decimal or hex with 0x prefix)",
                "length", "Memory range length (1-8192 bytes)");

        McpProtocolSelector.Selection selection;
        try {
            selection = McpProtocolSelector.select(input);
        } catch (IOException e) {
            log.error("Could not read the initial MCP request", e);
            return;
        }
        McpSyncServer server = null;
        io.modelcontextprotocol.modern.server.McpServer modernServer = null;
        io.modelcontextprotocol.modern.server.transport.StdioMcpTransport modernTransport = null;
        if (selection.legacy()) {
            // The legacy transport was created with the original input; replay the selected prefix.
            transport = new StdioServerTransportProvider(McpJsonDefaults.getMapper(),
                    selection.input(), restartTransport.output(System.out));
            // Transfer the registered specifications to the transport selected above.
            spec = McpServer.sync(transport).serverInfo("jspeccy-mcp", SERVER_VERSION)
                    .capabilities(McpSchema.ServerCapabilities.builder().tools(false).build());
            for (ToolDefinition definition : definitions) {
                registerLegacyTool(spec, definition);
            }
            server = spec.build();
        } else {
            var repository = new McpModernTools(definitions, toolUsage, this::invokeCounted);
            modernServer = io.modelcontextprotocol.modern.server.McpServer.builder()
                    .serverInfo(io.modelcontextprotocol.modern.McpSchema.Implementation.builder("jspeccy-mcp", SERVER_VERSION).build())
                    .feature(io.modelcontextprotocol.modern.server.feature.ToolsFeature.ofSync(repository))
                    .subscriptions(reactor.core.publisher.Flux::never)
                    .build();
            modernTransport = new io.modelcontextprotocol.modern.server.transport.StdioMcpTransport(
                    modernServer, McpJsonDefaults.getMapper(), selection.input(), System.out);
        }
        log.info("Registered {} MCP tools", definitions.size() + (selection.legacy() ? 0 : 1));
        log.info("MCP server started. Waiting for requests on stdin...");
        try {
            // Keep the command alive for the lifetime of the client connection, then close transport resources.
            if (selection.legacy()) {
                inputClosed.await();
            } else {
                modernTransport.start().block();
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            log.info("MCP server interrupted, shutting down");
        } finally {
            if (server != null) {
                server.closeGracefully();
            }
            if (modernServer != null) {
                modernServer.closeGracefully();
            }
            if (modernTransport != null) {
                modernTransport.closeGracefully().block();
            }
        }
    }

    /**
     * Registers a tool using the public toolCall API.
     * Arguments are passed as alternating name, description pairs; prefix optional names with '?'.
     */
    private void registerTool(
            McpServer.SyncSpecification<?> spec, String name, String description, String... args) {
        Map<String, Object> schema = buildSchema(args);
        ToolDefinition definition = new ToolDefinition(name, description, schema);
        definitions.add(definition);
        toolUsage.register(name);
        registerLegacyTool(spec, definition);
    }

    private void registerLegacyTool(McpServer.SyncSpecification<?> spec, ToolDefinition definition) {
        McpSchema.Tool tool = McpSchema.Tool.builder(definition.name(), definition.schema())
                .description(definition.description()).build();
        spec.toolCall(tool, (exchange, request) -> toolResult(invokeCounted(definition.name(), request.arguments())));
    }

    private String invokeCounted(String name, Map<String, Object> arguments) {
        toolUsage.record(name);
        if (name.equals("pause") || name.equals("get_status")
                || name.equals("get_cpu_state") || name.equals("get_breakpoint_hit")) {
            return invokeTool(name, arguments);
        }
        synchronized (tools) {
            return invokeTool(name, arguments);
        }
    }

    private McpSchema.CallToolResult toolResult(String result) {
        try {
            JsonNode json = JSON.readTree(result);
            boolean error = json.has("error")
                    || (json.has("success") && json.path("success").isBoolean()
                    && !json.path("success").asBoolean());
            return McpSchema.CallToolResult.builder().isError(error).addTextContent(result).build();
        } catch (JsonProcessingException e) {
            log.error("Tool returned invalid JSON", e);
            return McpSchema.CallToolResult.builder().isError(true)
                    .addTextContent("{\"error\":\"Invalid tool response\"}").build();
        }
    }

    /**
     * Builds a JSON schema map from alternating name/description pairs.
     */
    private Map<String, Object> buildSchema(String... args) {
        if (args.length == 0) {
            return Map.of("type", "object", "properties", Map.of());
        }
        LinkedHashMap<String, Object> properties = new LinkedHashMap<>();
        java.util.List<String> required = new java.util.ArrayList<>();
        for (int i = 0; i < args.length; i += 2) {
            boolean requiredArgument = !args[i].startsWith("?");
            String argName = requiredArgument ? args[i] : args[i].substring(1);
            String argDesc = (i + 1 < args.length) ? args[i + 1] : "";
            properties.put(argName, Map.of("type", "string", "description", argDesc));
            if (requiredArgument) {
                required.add(argName);
            }
        }
        return Map.of("type", "object", "properties", properties, "required", required);
    }

    /** Dispatches a tool call and converts unexpected failures into protocol error content. */
    private String invokeTool(String name, Map<String, Object> args) {
        try {
            return switch (name) {
                case "get_cpu_state" -> tools.getCpuState();
                case "read_memory" -> tools.readMemory(getStringArg(args, "address"), getStringArg(args, "length"));
                case "write_memory" -> tools.writeMemory(getStringArg(args, "address"), getStringArg(args, "data"));
                case "load_snapshot" -> tools.loadSnapshot(
                        getStringArg(args, "file_path"), getOptionalStringArg(args, "model"));
                case "save_snapshot" -> tools.saveSnapshot(getStringArg(args, "file_path"));
                case "start_time_machine_recording" -> tools.startTimeMachineRecording();
                case "save_time_machine_recording" -> tools.saveTimeMachineRecording(getStringArg(args, "file_path"));
                case "load_time_machine_recording" -> tools.loadTimeMachineRecording(
                        getStringArg(args, "file_path"), getOptionalStringArg(args, "model"));
                case "load_tape" -> tools.loadTape(getStringArg(args, "file_path"), getOptionalStringArg(args, "model"));
                case "play_tape" -> tools.playTape();
                case "stop_tape" -> tools.stopTape();
                case "insert_rom" -> tools.insertRom(getStringArg(args, "file_path"));
                case "eject_rom" -> tools.ejectRom();
                case "is_rom_inserted" -> tools.isRomInserted();
                case "start" -> tools.startEmulation();
                case "pause" -> tools.pauseEmulation();
                case "reset" -> tools.reset();
                case "step" -> tools.step();
                case "press_key" -> tools.pressKey(getStringArg(args, "key"), getStringArg(args, "frames"));
                case "trace_screen_writes" -> tools.traceScreenWrites(
                        getStringArg(args, "key"), getStringArg(args, "frames"));
                case "advance_frames" -> tools.advanceFrames(getStringArg(args, "frames"));
                case "get_status" -> tools.getStatus();
                case "set_breakpoint" -> tools.setBreakpoint(getStringArg(args, "address"));
                case "clear_breakpoint" -> tools.clearBreakpoint(getStringArg(args, "address"));
                case "get_breakpoint_hit" -> tools.getBreakpointHit();
                case "invoke_subroutine" -> tools.invokeSubroutine(
                        getStringArg(args, "address"),
                        getOptionalStringArg(args, "af"),
                        getOptionalStringArg(args, "bc"),
                        getOptionalStringArg(args, "de"),
                        getOptionalStringArg(args, "hl"),
                        getOptionalStringArg(args, "ix"),
                        getOptionalStringArg(args, "iy"),
                        getOptionalStringArg(args, "sp"),
                        getOptionalStringArg(args, "stack_args"),
                        getOptionalStringArg(args, "max_instructions"),
                        getOptionalStringArg(args, "trace_start"),
                        getOptionalStringArg(args, "trace_length"));
                case "set_model" -> tools.setModel(getStringArg(args, "model"));
                case "get_screen_text" -> tools.getScreenText(getOptionalStringArg(args, "format"));
                case "get_screen_image" -> tools.getScreenImage(getOptionalStringArg(args, "border_size"));
                case "trace_memory_reads" -> tools.traceMemoryReads(
                        getStringArg(args, "key"),
                        getStringArg(args, "frames"),
                        getStringArg(args, "address"),
                        getStringArg(args, "length"));
                case "trace_memory_writes" -> tools.traceMemoryWrites(
                        getStringArg(args, "key"),
                        getStringArg(args, "frames"),
                        getStringArg(args, "address"),
                        getStringArg(args, "length"));
                default -> "{\"error\": \"Unknown tool: " + name + "\"}";
            };
        } catch (Exception e) {
            log.error("Error executing tool {}", name, e);
            return "{\"error\": " + TextNode.valueOf(String.valueOf(e.getMessage())) + "}";
        }
    }

    /** Reads a required argument as text, rejecting absent fields before invoking a tool. */
    private String getStringArg(Map<String, Object> args, String key) {
        if (args == null || !args.containsKey(key)) {
            throw new IllegalArgumentException("Missing required argument: " + key);
        }
        Object val = args.get(key);
        return val != null ? val.toString() : "";
    }

    /** Reads an optional argument as text, returning an empty string when it is absent. */
    private String getOptionalStringArg(Map<String, Object> args, String key) {
        if (args == null || !args.containsKey(key)) {
            return "";
        }
        Object val = args.get(key);
        return val != null ? val.toString() : "";
    }
}
