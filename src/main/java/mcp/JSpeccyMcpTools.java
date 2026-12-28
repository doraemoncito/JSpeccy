package mcp;

import configuration.JSpeccySettings;
import lombok.extern.slf4j.Slf4j;
import machine.Keyboard;
import machine.MachineTypes;
import machine.Spectrum;
import service.DebugService;
import service.EmulatorLifecycleService;
import service.EmulatorStateService;
import service.SnapshotService;
import service.TapeAutoPlayCancellation;
import service.TapeService;
import service.dto.BreakpointHitView;
import service.dto.CpuStateView;
import service.dto.EmulatorStatusView;
import service.dto.MemoryDump;
import service.dto.MemoryWriteResult;
import service.dto.OperationResult;
import service.dto.ScreenCell;
import service.dto.SnapshotLoadOptions;
import service.dto.SnapshotLoadResult;
import service.dto.SnapshotSaveResult;
import service.dto.SubroutineCall;
import service.dto.SubroutineResult;
import service.dto.TapeLoadOptions;
import service.dto.TapeLoadResult;
import snapshots.Z80State;

import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Base64;
import java.util.HexFormat;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;

/**
 * MCP tool implementations for the ZX Spectrum emulator.
 * Each public method corresponds to an MCP tool registered by {@link jspeccy.JSpeccyMcpCommand}.
 * <p>
 * JSON parsing/formatting, argument validation and MCP-specific input (key presses, frame stepping)
 * stay here; emulator orchestration is delegated to the shared service beans, which keep the
 * {@code synchronized (spectrum)} locking the tools used previously.
 * Created as a bean by {@link JSpeccyMcpConfiguration}, not via component scanning.
 */
@Slf4j
public class JSpeccyMcpTools {

    private static final int KEY_RELEASE_FRAMES = 5;
    /** Maximum frames a single frame-bounded tool call may request (about 200 s of emulation at 50 fps). */
    static final int MAX_FRAMES_PER_CALL = 10000;

    private final Spectrum spectrum;
    private final SnapshotService snapshotService;
    private final TapeService tapeService;
    private final EmulatorLifecycleService lifecycle;
    private final TapeAutoPlayCancellation cancellation;
    private final EmulatorStateService state;
    private final DebugService debug;

    /**
     * Creates the tool facade for the shared emulator, binding the snapshot, tape, lifecycle, state
     * and debug operations to the application-context service beans. The Spring wiring uses this
     * constructor; JSON parsing/formatting and validation stay here while orchestration lives in the
     * services.
     */
    public JSpeccyMcpTools(Spectrum spectrum,
                           SnapshotService snapshotService,
                           TapeService tapeService,
                           EmulatorLifecycleService lifecycle,
                           TapeAutoPlayCancellation cancellation,
                           EmulatorStateService state,
                           DebugService debug) {
        this.spectrum = Objects.requireNonNull(spectrum, "spectrum");
        this.snapshotService = Objects.requireNonNull(snapshotService, "snapshotService");
        this.tapeService = Objects.requireNonNull(tapeService, "tapeService");
        this.lifecycle = Objects.requireNonNull(lifecycle, "lifecycle");
        this.cancellation = Objects.requireNonNull(cancellation, "cancellation");
        this.state = Objects.requireNonNull(state, "state");
        this.debug = Objects.requireNonNull(debug, "debug");
    }

    /**
     * Creates the tool facade bound to fixed emulator and settings instances, building the snapshot,
     * tape, lifecycle, state and debug services from them over a shared cancellation counter. Used by
     * tests and by headless callers that hold the {@code Spectrum} directly instead of the service
     * beans.
     */
    public JSpeccyMcpTools(Spectrum spectrum, JSpeccySettings settings) {
        this.spectrum = Objects.requireNonNull(spectrum, "spectrum");
        this.cancellation = new TapeAutoPlayCancellation();
        this.snapshotService = SnapshotService.forSpectrum(spectrum);
        this.tapeService = TapeService.forSpectrum(spectrum,
                Objects.requireNonNull(settings, "settings"), cancellation);
        this.lifecycle = EmulatorLifecycleService.forSpectrum(spectrum, cancellation);
        this.state = EmulatorStateService.forSpectrum(spectrum);
        this.debug = DebugService.forSpectrum(spectrum);
    }

    // =========================================================================
    // CPU State
    // =========================================================================

    /**
     * Returns the current Z80 CPU register state.
     *
     * @return JSON string with register values
     */
    public String getCpuState() {
        CpuStateView cpu = state.getCpuState();

        return String.format(
                "{" +
                "\"pc\": \"0x%04X\"," +
                "\"sp\": \"0x%04X\"," +
                "\"hl\": \"0x%04X\"," +
                "\"de\": \"0x%04X\"," +
                "\"bc\": \"0x%04X\"," +
                "\"af\": \"0x%04X\"," +
                "\"ix\": \"0x%04X\"," +
                "\"iy\": \"0x%04X\"," +
                "\"i\": \"0x%02X\"," +
                "\"r\": \"0x%02X\"," +
                "\"flags\": \"%s\"," +
                "\"iff1\": %b," +
                "\"iff2\": %b," +
                "\"halted\": %b," +
                "\"im\": %d," +
                "\"model\": \"%s\"" +
                "}",
                cpu.pc(),
                cpu.sp(),
                cpu.hl(),
                cpu.de(),
                cpu.bc(),
                cpu.af(),
                cpu.ix(),
                cpu.iy(),
                cpu.i(),
                cpu.r(),
                formatFlags(cpu.af() & 0xff),
                cpu.iff1(),
                cpu.iff2(),
                cpu.halted(),
                cpu.im().ordinal(),
                cpu.model().name()
        );
    }

    /** Formats the eight visible Z80 flag bits from the sign bit through carry. */
    private static String formatFlags(int f) {
        StringBuilder sb = new StringBuilder(9);
        sb.append((f & 0x80) != 0 ? '1' : '0'); // S
        sb.append((f & 0x40) != 0 ? '1' : '0'); // Z
        sb.append((f & 0x20) != 0 ? '1' : '0'); // 5
        sb.append((f & 0x10) != 0 ? '1' : '0'); // H
        sb.append((f & 0x08) != 0 ? '1' : '0'); // 3
        sb.append((f & 0x04) != 0 ? '1' : '0'); // P
        sb.append((f & 0x02) != 0 ? '1' : '0'); // N (ADDSUB)
        sb.append((f & 0x01) != 0 ? '1' : '0'); // C
        return sb.toString();
    }

    // =========================================================================
    // Memory
    // =========================================================================

    /**
     * Reads bytes from Spectrum memory.
     *
     * @param address start address (decimal or hex with 0x prefix)
     * @param length  number of bytes to read (max 256)
     * @return JSON string with hex dump
     */
    public String readMemory(String address, String length) {
        final int addr;
        final int len;
        try {
            addr = parseAddress(address);
            len = Integer.parseInt(length);
        } catch (IllegalArgumentException e) {
            return "{\"success\": false,\"error\": \"invalid address or length\"}";
        }
        if (addr < 0 || addr > 0xffff || len < 1 || len > 256 || len > 0x10000 - addr) {
            return "{\"success\": false,\"error\": \"memory range must be within 0x0000-0xFFFF and 1-256 bytes\"}";
        }

        MemoryDump dump = state.readMemory(addr, len);

        StringBuilder sb = new StringBuilder();
        sb.append("{\"address\": \"0x").append(String.format("%04X", addr));
        sb.append("\",\"length\": ").append(len);
        sb.append(",\"data\": \"").append(dump.hex());
        sb.append("\"}");
        return sb.toString();
    }

    /**
     * Writes bytes to Spectrum memory.
     *
     * @param address start address (decimal or hex with 0x prefix)
     * @param data    hex string of bytes to write
     * @return JSON string with result
     */
    public String writeMemory(String address, String data) {
        final int addr;
        try {
            addr = parseAddress(address);
        } catch (IllegalArgumentException e) {
            return "{\"success\": false,\"error\": \"invalid address or hex data\"}";
        }
        if (addr < 0 || addr > 0xffff || data == null || data.isEmpty()
                || data.length() > 2 * (0x10000 - addr)) {
            return "{\"success\": false,\"error\": \"memory range must be within 0x0000-0xFFFF and nonempty\"}";
        }
        final byte[] bytes;
        try {
            bytes = HexFormat.of().parseHex(data);
        } catch (IllegalArgumentException e) {
            return "{\"success\": false,\"error\": \"invalid address or hex data\"}";
        }

        MemoryWriteResult result = state.writeMemory(addr, bytes);
        if (!result.success()) {
            return errorJson(result.error());
        }

        return String.format("{\"address\": \"0x%04X\",\"bytes_written\": %d}",
                result.address(), result.bytesWritten());
    }

    // =========================================================================
    // Snapshots
    // =========================================================================

    /**
     * Loads a snapshot file or an RZX Time Machine recording.
     *
     * @param filePath path to the snapshot file
     * @return JSON string with result
     */
    public String loadSnapshot(String filePath) {
        return loadSnapshot(filePath, "");
    }

    /** Loads a snapshot or RZX file, optionally overriding its inferred Spectrum model. */
    public String loadSnapshot(String filePath, String model) {
        File file = new File(filePath);
        MachineTypes modelOverride;
        try {
            modelOverride = parseModelOverride(model);
        } catch (IllegalArgumentException e) {
            return errorJson("Invalid model: " + model);
        }
        // MCP loadSnapshot ignores SZX bundled tapes and cancels any pending tape bootstrap
        // by bumping the shared generation counter under the emulator lock, as before the migration.
        SnapshotLoadResult result = snapshotService.load(file,
                SnapshotLoadOptions.forMcp(cancellation::bump), modelOverride);
        if (!result.success()) {
            log.warn("Failed to load snapshot: {} ({})", filePath, result.error());
            return errorJson(result.error());
        }

        log.info("Loaded snapshot: {}", filePath);
        return String.format(
                "{\"success\": true,\"file\": %s,\"model\": \"%s\"}",
                quoteJson(filePath), result.model().name());
    }

    /** Starts capturing a local Time Machine RZX recording. */
    public String startTimeMachineRecording() {
        synchronized (spectrum) {
            try {
                spectrum.startRzxRecording();
            } catch (IllegalStateException e) {
                return errorJson(e.getMessage());
            }
        }
        return "{\"success\": true,\"message\": \"Time Machine recording started\"}";
    }

    /** Stops the active Time Machine capture and writes it to an .rzx file. */
    public String saveTimeMachineRecording(String filePath) {
        File file = new File(filePath);
        if (!file.getName().toLowerCase(Locale.ROOT).endsWith(".rzx")) {
            return errorJson("Time Machine recordings must use the .rzx extension");
        }
        SnapshotSaveResult result = snapshotService.save(file);
        if (!result.success()) {
            return errorJson(result.error());
        }
        return String.format("{\"success\": true,\"file\": %s}", quoteJson(filePath));
    }

    /** Loads and starts playback of a local RZX recording, optionally overriding its machine model. */
    public String loadTimeMachineRecording(String filePath, String model) {
        if (!filePath.toLowerCase(Locale.ROOT).endsWith(".rzx")) {
            return errorJson("Time Machine recordings must use the .rzx extension");
        }
        return loadSnapshot(filePath, model);
    }

    /**
     * Saves the current state as a snapshot file selected by its extension.
     *
     * @param filePath path for the saved snapshot
     * @return JSON string with result
     */
    public String saveSnapshot(String filePath) {
        File file = new File(filePath);
        SnapshotSaveResult result = snapshotService.save(file);
        if (!result.success()) {
            log.error("Failed to save snapshot: {} ({})", filePath, result.error());
            return errorJson(result.error());
        }
        log.info("Saved snapshot: {}", filePath);
        return String.format("{\"success\": true,\"file\": %s}", quoteJson(filePath));
    }

    // =========================================================================
    // Tape / ROM
    // =========================================================================

    /**
     * Loads a tape image file (.tzx, .tap, .z80 with tape, etc.).
     *
     * @param filePath path to the tape file
     * @return JSON string with result
     */
    public String loadTape(String filePath) {
        return loadTape(filePath, "");
    }

    /**
     * Loads a tape, optionally selecting a hardware model first, delegating the insert/auto-load
     * orchestration to {@link TapeService}. Model parsing/validation and the JSON result shape stay
     * here; the MCP fast auto-load flavour (extension gate, resume, bootstrap waiter) is applied.
     */
    public String loadTape(String filePath, String model) {
        File file = new File(filePath);
        if (!file.exists()) {
            return errorJson("File not found: " + filePath);
        }

        MachineTypes requestedModel = null;
        if (model != null && !model.isBlank()) {
            try {
                requestedModel = parseModelOverride(model);
            } catch (IllegalArgumentException e) {
                return errorJson("Invalid model: " + model);
            }
        }
        TapeLoadResult result = tapeService.loadTape(file, requestedModel, TapeLoadOptions.forMcp());
        if (!result.success()) {
            return errorJson(result.error());
        }
        if ("fast".equals(result.loading())) {
            return String.format("{\"success\": true,\"file\": %s,\"loading\": \"fast\"}", quoteJson(filePath));
        }
        return String.format("{\"success\": true,\"file\": %s}", quoteJson(filePath));
    }

    private static MachineTypes parseModelOverride(String model) {
        if (model == null || model.isBlank()) {
            return null;
        }
        return MachineTypes.valueOf(model.trim().toUpperCase(Locale.ROOT));
    }

    /**
     * Starts playing the loaded tape.
     *
     * @return JSON string with result
     */
    public String playTape() {
        OperationResult result = tapeService.playTape();
        if (!result.success()) {
            return errorJson(result.error());
        }
        return String.format("{\"success\": true,\"message\": %s}", quoteJson(result.message()));
    }

    /**
     * Stops tape playback.
     *
     * @return JSON string with result
     */
    public String stopTape() {
        OperationResult result = tapeService.stopTape();
        if (!result.success()) {
            return errorJson(result.error());
        }
        return String.format("{\"success\": true,\"message\": %s}", quoteJson(result.message()));
    }

    /**
     * Inserts an IF2 ROM cartridge.
     *
     * @param filePath path to the ROM file
     * @return JSON string with result
     */
    public String insertRom(String filePath) {
        File file = new File(filePath);
        if (!file.exists()) {
            return errorJson("File not found: " + filePath);
        }
        if (tapeService.insertRom(file)) {
            return String.format("{\"success\": true,\"file\": %s}", quoteJson(filePath));
        }
        return errorJson("Failed to insert ROM");
    }

    /**
     * Ejects the IF2 ROM cartridge.
     *
     * @return JSON string with result
     */
    public String ejectRom() {
        tapeService.ejectRom();
        return "{\"success\": true,\"message\": \"IF2 ROM ejected\"}";
    }

    /**
     * Checks if an IF2 ROM is currently inserted.
     *
     * @return JSON string with insertion status
     */
    public String isRomInserted() {
        return String.format("{\"inserted\": %b}", tapeService.isRomInserted());
    }

    // =========================================================================
    // Emulator Control
    // =========================================================================

    /**
     * Starts (resumes) emulation.
     *
     * @return JSON string with result
     */
    public String startEmulation() {
        lifecycle.start();
        return "{\"success\": true,\"paused\": false}";
    }

    /**
     * Pauses emulation.
     *
     * @return JSON string with result
     */
    public String pauseEmulation() {
        lifecycle.pause();
        return "{\"success\": true,\"paused\": true}";
    }

    /**
     * Resets the Spectrum (soft reset).
     *
     * @return JSON string with result
     */
    public String reset() {
        lifecycle.reset();
        return "{\"success\": true,\"message\": \"Spectrum reset\"}";
    }

    /**
     * Executes a single frame of emulation using Spectrum's normal execution path.
     * This includes ULA timing, tape playback, and sound updates.
     *
     * @return JSON string with result
     */
    public String step() {
        synchronized (spectrum) {
            if (!spectrum.isPaused()) {
                spectrum.stopEmulation();
            }
            // Use Spectrum's generateFrame() which handles Z80 execution,
            // ULA timing, tape, and sound — not just z80.execute()
            spectrum.generateFrame();
            if (spectrum.isMcpFrameInterrupted()) {
                return String.format("{\"success\": true,\"frames\": %d,\"stopped\": \"breakpoint\"}",
                        spectrum.getClock().getFrames());
            }
            spectrum.drawFrame();
            return String.format("{\"success\": true,\"frames\": %d}", spectrum.getClock().getFrames());
        }
    }

    /**
     * Presses a keyboard key while the emulator advances a bounded number of frames.
     *
     * @param keyName key name such as LEFT, RIGHT, UP, DOWN, SPACE, ENTER, a single letter/digit, or a SHIFT/SYMBOL chord
     * @param frameCount number of frames to hold the key (1-{@value #MAX_FRAMES_PER_CALL})
     * @return JSON string with the result
     */
    public String pressKey(String keyName, String frameCount) {
        final int frames;
        try {
            frames = Integer.parseInt(frameCount);
        } catch (NumberFormatException e) {
            return "{\"success\": false,\"error\": \"frames must be an integer\"}";
        }
        if (frames < 1 || frames > MAX_FRAMES_PER_CALL) {
            return String.format(
                    "{\"success\": false,\"error\": \"frames must be between 1 and %d\"}", MAX_FRAMES_PER_CALL);
        }
        final List<Keyboard.SpectrumKey> keys;
        try {
            keys = parseSpectrumKeys(keyName);
        } catch (IllegalArgumentException e) {
            return errorJson(e.getMessage());
        }

        var keyboard = spectrum.getKeyboard();
        boolean wasRunning;
        long firstFrame;
        int keyboardPortState;
        synchronized (spectrum) {
            wasRunning = !spectrum.isPaused();
            firstFrame = spectrum.getClock().getFrames();
            keys.forEach(key -> keyboard.setSpectrumKey(key, true));
            keyboardPortState = keyboard.readKeyboardPort(0x00ff, false);
            if (!wasRunning) {
                spectrum.startEmulation();
            }
        }
        FrameWait result;
        FrameWait releaseResult = null;
        long[] releaseFrame = new long[1];
        boolean[] released = new boolean[1];
        Runnable releaseKeys = () -> {
            if (!released[0]) {
                for (int i = keys.size() - 1; i >= 0; i--) {
                    keyboard.setSpectrumKey(keys.get(i), false);
                }
                releaseFrame[0] = spectrum.getClock().getFrames();
                released[0] = true;
            }
        };
        try {
            try {
                result = waitForFrames(firstFrame, frames, releaseKeys);
            } finally {
                synchronized (spectrum) {
                    releaseKeys.run();
                }
            }
            if (result.error() == null && !result.stopped()) {
                releaseResult = waitForFrames(releaseFrame[0], KEY_RELEASE_FRAMES,
                        wasRunning ? () -> {} : spectrum::stopEmulation);
            }
        } finally {
            if (!wasRunning) {
                synchronized (spectrum) {
                    if (!spectrum.isPaused()) {
                        spectrum.stopEmulation();
                    }
                }
            }
        }
        if (result.error() != null) {
            return result.error();
        }
        if (releaseResult != null && releaseResult.error() != null) {
            return releaseResult.error();
        }
        return String.format("{\"success\": true,\"key\": %s,\"frames\": %d,\"keyboard_port\": \"0x%02X\"%s}",
                quoteJson(keyName.toUpperCase(Locale.ROOT)), result.frames(), keyboardPortState,
                result.stopped() || (releaseResult != null && releaseResult.stopped())
                        ? ",\"stopped\": \"paused\"" : "");
    }

    /**
     * Advances the emulator a bounded number of frames without a key press.
     *
     * @param frameCount number of frames to advance (1-{@value #MAX_FRAMES_PER_CALL})
     * @return JSON string with the result
     */
    public String advanceFrames(String frameCount) {
        final int frames;
        try {
            frames = Integer.parseInt(frameCount);
        } catch (NumberFormatException e) {
            return "{\"success\": false,\"error\": \"frames must be an integer\"}";
        }
        if (frames < 1 || frames > MAX_FRAMES_PER_CALL) {
            return String.format(
                    "{\"success\": false,\"error\": \"frames must be between 1 and %d\"}", MAX_FRAMES_PER_CALL);
        }

        boolean wasRunning;
        long firstFrame;
        synchronized (spectrum) {
            wasRunning = !spectrum.isPaused();
            firstFrame = spectrum.getClock().getFrames();
            if (!wasRunning) {
                spectrum.startEmulation();
            }
        }
        FrameWait result;
        try {
            result = waitForFrames(firstFrame, frames,
                    wasRunning ? () -> {} : spectrum::stopEmulation);
        } finally {
            if (!wasRunning) {
                synchronized (spectrum) {
                    if (!spectrum.isPaused()) {
                        spectrum.stopEmulation();
                    }
                }
            }
        }
        if (result.error() != null) {
            return result.error();
        }
        return String.format("{\"success\": true,\"frames\": %d%s}", result.frames(),
                result.stopped() ? ",\"stopped\": \"paused\"" : "");
    }

    private record FrameWait(long frames, boolean stopped, String error) {}

    /** Waits for frames or an external pause, sampling the clock under the emulator lock. */
    private FrameWait waitForFrames(long firstFrame, int requestedFrames, Runnable onComplete) {
        long timeoutMillis = requestedFrames * 100L + 2000L;
        long deadline = System.nanoTime() + java.util.concurrent.TimeUnit.MILLISECONDS.toNanos(timeoutMillis);
        long lastFrame = firstFrame;
        long advanced = 0;
        try {
            while (true) {
                synchronized (spectrum) {
                    long currentFrame = spectrum.getClock().getFrames();
                    advanced += currentFrame >= lastFrame ? currentFrame - lastFrame : currentFrame;
                    lastFrame = currentFrame;
                    if (spectrum.isPaused()) {
                        onComplete.run();
                        return new FrameWait(advanced, true, null);
                    }
                    if (advanced >= requestedFrames) {
                        onComplete.run();
                        return new FrameWait(advanced, false, null);
                    }
                }
                if (System.nanoTime() >= deadline) {
                    return new FrameWait(0, false,
                            "{\"success\": false,\"error\": \"emulator did not advance frames before timeout\"}");
                }
                Thread.sleep(1);
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return new FrameWait(0, false,
                    "{\"success\": false,\"error\": \"interrupted while waiting for emulation frames\"}");
        }
    }

    /** Parses a single key or a modifier chord such as SHIFT+P. */
    private static List<Keyboard.SpectrumKey> parseSpectrumKeys(String keyName) {
        if (keyName == null) {
            throw new IllegalArgumentException("key is required");
        }
        String[] parts = keyName.trim().split("\\+", -1);
        if (parts.length == 0 || parts.length > 4) {
            throw new IllegalArgumentException("key chord must contain between one and four keys");
        }
        List<Keyboard.SpectrumKey> keys = new ArrayList<>(parts.length);
        for (String part : parts) {
            Keyboard.SpectrumKey key = parseSpectrumKey(part.trim());
            if (keys.contains(key)) {
                throw new IllegalArgumentException("key chord cannot repeat a key");
            }
            keys.add(key);
        }
        return List.copyOf(keys);
    }

    /** Maps supported MCP key names to Spectrum keys. */
    private static Keyboard.SpectrumKey parseSpectrumKey(String keyName) {
        if (keyName == null) {
            throw new IllegalArgumentException("key is required");
        }
        if (keyName.isEmpty()) {
            throw new IllegalArgumentException("key chord cannot contain an empty key");
        }
        return switch (keyName.trim().toUpperCase(Locale.ROOT)) {
            case "LEFT" -> Keyboard.SpectrumKey.LEFT;
            case "RIGHT" -> Keyboard.SpectrumKey.RIGHT;
            case "UP" -> Keyboard.SpectrumKey.UP;
            case "DOWN" -> Keyboard.SpectrumKey.DOWN;
            case "SPACE" -> Keyboard.SpectrumKey.SPACE;
            case "ENTER" -> Keyboard.SpectrumKey.ENTER;
            case "SHIFT", "CAPS_SHIFT" -> Keyboard.SpectrumKey.CAPS_SHIFT;
            case "SYMBOL", "SYMBOL_SHIFT" -> Keyboard.SpectrumKey.SYMBOL_SHIFT;
            default -> {
                String key = keyName.trim();
                if (key.length() != 1 || key.charAt(0) > 0x7f || !Character.isLetterOrDigit(key.charAt(0))) {
                    throw new IllegalArgumentException("key must be an arrow, SPACE, ENTER, SHIFT, SYMBOL, or one letter/digit");
                }
                Keyboard.SpectrumKey spectrumKey = Keyboard.SpectrumKey.fromChar(key.charAt(0));
                if (spectrumKey == null) {
                    throw new IllegalArgumentException("key must be an arrow, SPACE, ENTER, SHIFT, SYMBOL, or one letter/digit");
                }
                yield spectrumKey;
            }
        };
    }

    /**
     * Captures program counters that modify screen memory while applying a key.
     *
     * @param keyName key to press
     * @param frameCount number of frames to hold the key (1-{@value #MAX_FRAMES_PER_CALL})
     * @return JSON string with the most frequent screen-writing instruction addresses
     */
    public String traceScreenWrites(String keyName, String frameCount) {
        debug.startScreenWriteTrace();
        String keyResult;
        List<Spectrum.ScreenWriteTraceEntry> writes;
        long dropped;
        try {
            keyResult = "NONE".equalsIgnoreCase(keyName)
                    ? advanceFrames(frameCount)
                    : pressKey(keyName, frameCount);
        } finally {
            writes = debug.stopScreenWriteTrace();
            dropped = debug.getScreenWriteTraceDropped();
        }
        if (!keyResult.contains("\"success\": true")) {
            return keyResult;
        }

        Map<Integer, Integer> writesByProgramCounter = new HashMap<>();
        Map<Integer, Spectrum.ScreenWriteTraceEntry> firstWriteByProgramCounter = new HashMap<>();
        for (Spectrum.ScreenWriteTraceEntry write : writes) {
            writesByProgramCounter.merge(write.programCounter(), 1, Integer::sum);
            firstWriteByProgramCounter.putIfAbsent(write.programCounter(), write);
        }
        List<Map.Entry<Integer, Integer>> topProgramCounters = new ArrayList<>(writesByProgramCounter.entrySet());
        topProgramCounters.sort(Map.Entry.<Integer, Integer>comparingByValue()
                .reversed()
                .thenComparing(Map.Entry.comparingByKey()));

        StringBuilder result = new StringBuilder("{\"success\": true,\"key_result\": ")
                .append(keyResult)
                .append(",\"screen_writes\": ").append(writes.size())
                .append(",\"dropped\": ").append(dropped)
                .append(",\"top_program_counters\": [");
        for (int index = 0; index < Math.min(32, topProgramCounters.size()); index++) {
            if (index > 0) {
                result.append(',');
            }
            Map.Entry<Integer, Integer> entry = topProgramCounters.get(index);
            Spectrum.ScreenWriteTraceEntry firstWrite = firstWriteByProgramCounter.get(entry.getKey());
            result.append(String.format(
                    "{\"pc\": \"0x%04X\",\"writes\": %d,\"first_address\": \"0x%04X\","
                            + "\"hl\": \"0x%04X\",\"de\": \"0x%04X\",\"bc\": \"0x%04X\"}",
                    entry.getKey(),
                    entry.getValue(),
                    firstWrite.address(),
                    firstWrite.hl(),
                    firstWrite.de(),
                    firstWrite.bc()));
        }
        return result.append("]}").toString();
    }


    /**
     * Gets the current emulator state (paused/running, model, etc.).
     *
     * @return JSON string with emulator state
     */
    public String getStatus() {
        EmulatorStatusView status = state.getStatus();
        return String.format(
                "{\"paused\": %b,\"model\": \"%s\",\"tape_playing\": %b,\"tape_ready\": %b,\"tape_block\": %d,\"tape_blocks\": %d,\"tape_at_end\": %b,\"frames\": %d}",
                status.paused(),
                status.model().name(),
                status.tapePlaying(),
                status.tapeReady(),
                status.tapeBlock(),
                status.tapeBlocks(),
                status.tapeAtEnd(),
                status.frames()
        );
    }

    /**
     * Sets a breakpoint at the given address.
     *
     * @param address address to break on
     * @return JSON string with result
     */
    public String setBreakpoint(String address) {
        final int addr;
        try {
            addr = parseWord(address);
        } catch (IllegalArgumentException e) {
            return errorJson("address must be between 0x0000 and 0xFFFF");
        }
        debug.setBreakpoint(addr);
        log.info("Breakpoint set at 0x{}", String.format("%04X", addr));
        return String.format("{\"success\": true,\"address\": \"0x%04X\"}", addr);
    }

    /**
     * Clears a breakpoint at the given address.
     *
     * @param address address to clear breakpoint from
     * @return JSON string with result
     */
    public String clearBreakpoint(String address) {
        final int addr;
        try {
            addr = parseWord(address);
        } catch (IllegalArgumentException e) {
            return errorJson("address must be between 0x0000 and 0xFFFF");
        }
        debug.clearBreakpoint(addr);
        log.info("Breakpoint cleared at 0x{}", String.format("%04X", addr));
        return String.format("{\"success\": true,\"address\": \"0x%04X\"}", addr);
    }

    /** Returns the register snapshot captured at the last breakpoint, or reports that none was hit. */
    public String getBreakpointHit() {
        Optional<BreakpointHitView> hit = debug.getBreakpointHit();
        if (hit.isEmpty()) {
            return "{\"success\": true,\"hit\": false}";
        }
        BreakpointHitView captured = hit.get();
        Z80State state = captured.cpuState();
        return String.format(
                "{\"success\": true,\"hit\": true,\"address\": \"0x%04X\",\"opcode\": \"0x%02X\","
                        + "\"af\": \"0x%04X\",\"hl\": \"0x%04X\",\"de\": \"0x%04X\",\"bc\": \"0x%04X\","
                        + "\"sp\": \"0x%04X\",\"ix\": \"0x%04X\",\"iy\": \"0x%04X\",\"i\": \"0x%02X\",\"r\": \"0x%02X\","
                        + "\"af_alt\": \"0x%04X\",\"bc_alt\": \"0x%04X\",\"de_alt\": \"0x%04X\",\"hl_alt\": \"0x%04X\","
                        + "\"memptr\": \"0x%04X\",\"flags\": \"%s\",\"iff1\": %b,\"iff2\": %b,\"int_line\": %b,"
                        + "\"nmi\": %b,\"pending_ei\": %b,\"halted\": %b,\"im\": %d}",
                captured.address(),
                captured.opcode(),
                state.getRegAF(),
                state.getRegHL(),
                state.getRegDE(),
                state.getRegBC(),
                state.getRegSP(),
                state.getRegIX(),
                state.getRegIY(),
                state.getRegI(),
                state.getRegR(),
                state.getRegAFx(),
                state.getRegBCx(),
                state.getRegDEx(),
                state.getRegHLx(),
                state.getMemPtr(),
                formatFlags(state.getRegF()),
                state.isIFF1(),
                state.isIFF2(),
                state.isINTLine(),
                state.isNMI(),
                state.isPendingEI(),
                state.isHalted(),
                state.getIM().ordinal());
    }

    /** Invokes a paused Z80 subroutine with optional register overrides and a bounded instruction budget. */
    public String invokeSubroutine(String address, String af, String bc, String de, String hl,
                                   String ix, String iy, String sp, String stackArguments, String maxInstructions,
                                   String traceStartAddress, String traceLengthValue) {
        final int targetAddress;
        final int instructionLimit;
        final int traceStart;
        final int traceLength;
        final Integer afValue;
        final Integer bcValue;
        final Integer deValue;
        final Integer hlValue;
        final Integer ixValue;
        final Integer iyValue;
        final Integer spValue;
        final List<Integer> stackArgumentValues;
        try {
            targetAddress = parseAddress(address);
            instructionLimit = maxInstructions == null || maxInstructions.isBlank()
                    ? 100_000 : Integer.parseInt(maxInstructions);
            traceStart = traceStartAddress == null || traceStartAddress.isBlank()
                    ? 0x4000
                    : parseAddress(traceStartAddress);
            traceLength = traceLengthValue == null || traceLengthValue.isBlank()
                    ? 0x1b00
                    : Integer.parseInt(traceLengthValue);
            afValue = parseOptionalRegister(af);
            bcValue = parseOptionalRegister(bc);
            deValue = parseOptionalRegister(de);
            hlValue = parseOptionalRegister(hl);
            ixValue = parseOptionalRegister(ix);
            iyValue = parseOptionalRegister(iy);
            spValue = parseOptionalRegister(sp);
            stackArgumentValues = parseStackArguments(stackArguments);
        } catch (IllegalArgumentException e) {
            return "{\"success\": false,\"error\": \"invalid address, register, or instruction limit\"}";
        }
        if (targetAddress < 0 || targetAddress >= 0xffff) {
            return "{\"success\": false,\"error\": \"address must be between 0x0000 and 0xFFFE\"}";
        }
        if (instructionLimit < 1 || instructionLimit > 100_000) {
            return "{\"success\": false,\"error\": \"instruction limit must be between 1 and 100000\"}";
        }
        if (traceStart < 0 || traceStart > 0xffff || traceLength < 1 || traceLength > 8192
                || traceStart + traceLength > 0x10000) {
            return "{\"success\": false,\"error\": \"trace range must be within 0x0000-0xFFFF and 1-8192 bytes\"}";
        }

        SubroutineResult result = debug.invokeSubroutine(new SubroutineCall(
                targetAddress, instructionLimit, traceStart, traceLength,
                afValue, bcValue, deValue, hlValue, ixValue, iyValue, spValue, stackArgumentValues));
        if (!result.success()) {
            return errorJson(result.error());
        }

        Map<Integer, Integer> writesByProgramCounter = new HashMap<>();
        Map<Integer, Spectrum.MemoryWriteTraceEntry> firstWriteByProgramCounter = new HashMap<>();
        Map<Integer, Integer> readsByProgramCounter = new HashMap<>();
        Map<Integer, Integer> firstReadAddressByProgramCounter = new HashMap<>();
        for (Spectrum.MemoryReadTraceEntry read : result.memoryReads()) {
            readsByProgramCounter.merge(read.programCounter(), 1, Integer::sum);
            firstReadAddressByProgramCounter.putIfAbsent(read.programCounter(), read.address());
        }
        for (Spectrum.MemoryWriteTraceEntry write : result.memoryWrites()) {
            writesByProgramCounter.merge(write.programCounter(), 1, Integer::sum);
            firstWriteByProgramCounter.putIfAbsent(write.programCounter(), write);
        }
        List<Map.Entry<Integer, Integer>> topReadProgramCounters = new ArrayList<>(readsByProgramCounter.entrySet());
        topReadProgramCounters.sort(Map.Entry.<Integer, Integer>comparingByValue()
                .reversed()
                .thenComparing(Map.Entry.comparingByKey()));
        List<Map.Entry<Integer, Integer>> topProgramCounters = new ArrayList<>(writesByProgramCounter.entrySet());
        topProgramCounters.sort(Map.Entry.<Integer, Integer>comparingByValue()
                .reversed()
                .thenComparing(Map.Entry.comparingByKey()));

        StringBuilder output = new StringBuilder(String.format(
                "{\"success\": %b,\"returned\": %b,\"address\": \"0x%04X\",\"instructions\": %d,\"frames\": %d,\"trace_start\": \"0x%04X\",\"trace_length\": %d,\"memory_reads\": %d,\"reads_dropped\": %d,\"top_read_program_counters\": [",
                result.returned(),
                result.returned(),
                result.address(),
                result.instructions(),
                result.frames(),
                result.traceStart(),
                result.traceLength(),
                result.memoryReads().size(),
                result.readsDropped()));
        for (int index = 0; index < Math.min(32, topReadProgramCounters.size()); index++) {
            if (index > 0) {
                output.append(',');
            }
            Map.Entry<Integer, Integer> entry = topReadProgramCounters.get(index);
            output.append(String.format(
                    "{\"pc\": \"0x%04X\",\"reads\": %d,\"first_address\": \"0x%04X\"}",
                    entry.getKey(),
                    entry.getValue(),
                    firstReadAddressByProgramCounter.get(entry.getKey())));
        }
        output.append("],\"memory_writes\": ").append(result.memoryWrites().size())
                .append(",\"writes_dropped\": ").append(result.writesDropped())
                .append(",\"top_program_counters\": [");
        for (int index = 0; index < Math.min(32, topProgramCounters.size()); index++) {
            if (index > 0) {
                output.append(',');
            }
            Map.Entry<Integer, Integer> entry = topProgramCounters.get(index);
            Spectrum.MemoryWriteTraceEntry firstWrite = firstWriteByProgramCounter.get(entry.getKey());
            output.append(String.format(
                    "{\"pc\": \"0x%04X\",\"writes\": %d,\"first_address\": \"0x%04X\",\"first_value\": \"0x%02X\",\"hl\": \"0x%04X\",\"de\": \"0x%04X\",\"bc\": \"0x%04X\"}",
                    entry.getKey(),
                    entry.getValue(),
                    firstWrite.address(),
                    firstWrite.value(),
                    firstWrite.hl(),
                    firstWrite.de(),
                    firstWrite.bc()));
        }
        return output.append("]}").toString();
    }

    private static Integer parseOptionalRegister(String value) {
        if (value == null || value.isBlank()) {
            return null;
        }
        int register = parseAddress(value);
        if (register < 0 || register > 0xffff) {
            throw new IllegalArgumentException("register value outside 16-bit range");
        }
        return register;
    }

    private static List<Integer> parseStackArguments(String value) {
        if (value == null || value.isBlank()) {
            return List.of();
        }
        String[] parts = value.trim().split("[,\\s]+");
        if (parts.length > 32) {
            throw new IllegalArgumentException("too many stack arguments");
        }
        List<Integer> arguments = new ArrayList<>(parts.length);
        for (String part : parts) {
            Integer argument = parseOptionalRegister(part);
            if (argument == null) {
                throw new IllegalArgumentException("empty stack argument");
            }
            arguments.add(argument);
        }
        return List.copyOf(arguments);
    }

    /**
     * Changes the Spectrum hardware model.
     *
     * @param model model name (SPECTRUM48K, SPECTRUM128K, SPECTRUM16K, SPECTRUMPLUS3)
     * @return JSON string with result
     */
    public String setModel(String model) {
        MachineTypes mt;
        try {
            mt = MachineTypes.valueOf(model.toUpperCase(Locale.ROOT));
        } catch (IllegalArgumentException e) {
            return "{\"success\": false,\"error\": \"Valid models: SPECTRUM48K, SPECTRUM128K, SPECTRUM16K, SPECTRUMPLUS3\"}";
        }
        if (lifecycle.currentModel() == mt) {
            return String.format("{\"success\": true,\"message\": \"Already model %s\"}", model);
        }
        lifecycle.setModel(mt);
        return String.format("{\"success\": true,\"model\": \"%s\"}", model);
    }

    // =========================================================================
    // Screen
    // =========================================================================

    /**
     * Returns the screen content as a text grid.
     * Uses Spectrum's scrAddr table for correct address calculation on all models (48K/128K/+2/+3).
     * Uses readScreenByte() which handles bank switching for 128K models.
     *
     * @return JSON string with the 24x32 character grid and attributes
     */
    public String getScreenText() {
        return getScreenText("");
    }

    /** Returns either the attributed cell grid or compact text lines. */
    public String getScreenText(String format) {
        boolean textOnly = "text".equalsIgnoreCase(format);
        if (format != null && !format.isBlank() && !textOnly && !"cells".equalsIgnoreCase(format)) {
            return "{\"success\": false,\"error\": \"format must be cells or text\"}";
        }
        if (textOnly) {
            List<String> textLines = state.captureScreenText();
            StringBuilder lines = new StringBuilder("[");
            for (int row = 0; row < textLines.size(); row++) {
                if (row > 0) lines.append(",");
                appendJsonString(lines, textLines.get(row));
            }
            lines.append("]");
            return "{\"lines\": " + lines + "}";
        }

        List<List<ScreenCell>> rows = state.captureScreenCells();
        StringBuilder lines = new StringBuilder("[");
        for (int row = 0; row < rows.size(); row++) {
            if (row > 0) lines.append(",");
            lines.append("[");
            List<ScreenCell> cells = rows.get(row);
            for (int col = 0; col < cells.size(); col++) {
                if (col > 0) lines.append(",");

                ScreenCell cell = cells.get(col);
                lines.append("{");
                lines.append("\"ch\": ");
                appendJsonString(lines, cell.character());
                lines.append(",");
                lines.append("\"ink\": ").append(cell.ink()).append(",");
                lines.append("\"paper\": ").append(cell.paper()).append(",");
                lines.append("\"bright\": ").append(cell.bright());
                lines.append("}");
            }
            lines.append("]");
        }
        lines.append("]");
        return "{\"rows\": " + lines + "}";
    }

    /** Appends one correctly escaped JSON string value to the supplied output buffer. */
    private static void appendJsonString(StringBuilder output, char value) {
        output.append('"');
        appendJsonCharacter(output, value);
        output.append('"');
    }

    private static void appendJsonString(StringBuilder output, CharSequence value) {
        output.append('"');
        for (int index = 0; index < value.length(); index++) {
            appendJsonCharacter(output, value.charAt(index));
        }
        output.append('"');
    }

    private static void appendJsonCharacter(StringBuilder output, char character) {
        switch (character) {
            case '"' -> output.append("\\\"");
            case '\\' -> output.append("\\\\");
            case '\b' -> output.append("\\b");
            case '\f' -> output.append("\\f");
            case '\n' -> output.append("\\n");
            case '\r' -> output.append("\\r");
            case '\t' -> output.append("\\t");
            default -> {
                if (character < 0x20) {
                    output.append(String.format("\\u%04x", (int) character));
                } else {
                    output.append(character);
                }
            }
        }
    }

    private static String quoteJson(String value) {
        if (value == null) {
            return "null";
        }
        StringBuilder output = new StringBuilder(value.length() + 2);
        appendJsonString(output, value);
        return output.toString();
    }

    private static String errorJson(String message) {
        return "{\"success\": false,\"error\": " + quoteJson(message) + "}";
    }

    /**
     * Captures the current screen as a base64-encoded PNG image.
     * Renders independently of the active display pipeline.
     *
     * @return JSON string with base64-encoded PNG data
     */
    public String getScreenImage() {
        return getScreenImage("none");
    }

    /** Captures the current screen with the requested border size without changing emulator settings. */
    public String getScreenImage(String borderSize) {
        int requestedBorderMode = parseBorderMode(borderSize);
        BufferedImage capture = state.captureScreenImage(requestedBorderMode);
        if (capture == null) {
            return "{\"success\": false,\"error\": \"Screen image not available\"}";
        }
        try {
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            if (!ImageIO.write(capture, "png", baos)) {
                return "{\"success\": false,\"error\": \"PNG encoder not available\"}";
            }
            String base64 = Base64.getEncoder().encodeToString(baos.toByteArray());
            return String.format("{\"success\": true,\"format\": \"png\",\"width\": %d,\"height\": %d,\"data\": \"%s\"}",
                    capture.getWidth(), capture.getHeight(), base64);
        } catch (IOException e) {
            log.error("Failed to capture screen image", e);
            return "{\"success\": false,\"error\": \"Failed to encode screen image\"}";
        }
    }

    /** Traces CPU reads from a bounded range while advancing frames with an optional key held. */
    public String traceMemoryReads(String keyName, String frameCount, String startAddress, String length) {
        int start;
        int rangeLength;
        try {
            start = parseAddress(startAddress);
            rangeLength = Integer.parseInt(length);
        } catch (IllegalArgumentException e) {
            return "{\"success\": false,\"error\": \"invalid memory range\"}";
        }
        if (rangeLength < 1 || rangeLength > 8192 || start < 0 || start > 0xffff
                || rangeLength > 0x10000 - start) {
            return "{\"success\": false,\"error\": \"memory range must be within 0x0000-0xFFFF and at most 8192 bytes\"}";
        }

        debug.startMemoryReadTrace(start, rangeLength);
        String frameResult;
        List<Spectrum.MemoryReadTraceEntry> reads;
        long dropped;
        try {
            frameResult = "NONE".equalsIgnoreCase(keyName)
                    ? advanceFrames(frameCount)
                    : pressKey(keyName, frameCount);
        } finally {
            reads = debug.stopMemoryReadTrace();
            dropped = debug.getMemoryReadTraceDropped();
        }
        if (!frameResult.contains("\"success\": true")) {
            return frameResult;
        }

        Map<Integer, Integer> readsByProgramCounter = new HashMap<>();
        Map<Integer, Spectrum.MemoryReadTraceEntry> firstReadByProgramCounter = new HashMap<>();
        for (Spectrum.MemoryReadTraceEntry read : reads) {
            readsByProgramCounter.merge(read.programCounter(), 1, Integer::sum);
            firstReadByProgramCounter.putIfAbsent(read.programCounter(), read);
        }
        List<Map.Entry<Integer, Integer>> topProgramCounters = new ArrayList<>(readsByProgramCounter.entrySet());
        topProgramCounters.sort(Map.Entry.<Integer, Integer>comparingByValue()
                .reversed()
                .thenComparing(Map.Entry.comparingByKey()));

        StringBuilder result = new StringBuilder("{\"success\": true,\"frame_result\": ")
                .append(frameResult)
                .append(String.format(",\"range\": \"0x%04X-0x%04X\",\"memory_reads\": %d,\"dropped\": %d,\"top_program_counters\": [",
                        start,
                        start + rangeLength - 1,
                        reads.size(),
                        dropped));
        for (int index = 0; index < Math.min(32, topProgramCounters.size()); index++) {
            if (index > 0) {
                result.append(',');
            }
            Map.Entry<Integer, Integer> entry = topProgramCounters.get(index);
            Spectrum.MemoryReadTraceEntry firstRead = firstReadByProgramCounter.get(entry.getKey());
            result.append(String.format(
                    "{\"pc\": \"0x%04X\",\"reads\": %d,\"first_address\": \"0x%04X\"}",
                    entry.getKey(),
                    entry.getValue(),
                    firstRead.address()));
        }
        return result.append("]}").toString();
    }

    /** Traces CPU writes to a bounded range while advancing frames with an optional key held. */
    public String traceMemoryWrites(String keyName, String frameCount, String startAddress, String length) {
        int start;
        int rangeLength;
        try {
            start = parseAddress(startAddress);
            rangeLength = Integer.parseInt(length);
        } catch (IllegalArgumentException e) {
            return "{\"success\": false,\"error\": \"invalid memory range\"}";
        }
        if (rangeLength < 1 || rangeLength > 8192 || start < 0 || start > 0xffff
                || rangeLength > 0x10000 - start) {
            return "{\"success\": false,\"error\": \"memory range must be within 0x0000-0xFFFF and at most 8192 bytes\"}";
        }

        debug.startMemoryWriteTrace(start, rangeLength);
        String frameResult;
        List<Spectrum.MemoryWriteTraceEntry> writes;
        long dropped;
        try {
            frameResult = "NONE".equalsIgnoreCase(keyName)
                    ? advanceFrames(frameCount)
                    : pressKey(keyName, frameCount);
        } finally {
            writes = debug.stopMemoryWriteTrace();
            dropped = debug.getMemoryWriteTraceDropped();
        }
        if (!frameResult.contains("\"success\": true")) {
            return frameResult;
        }

        Map<Integer, Integer> writesByProgramCounter = new HashMap<>();
        Map<Integer, Spectrum.MemoryWriteTraceEntry> firstWriteByProgramCounter = new HashMap<>();
        for (Spectrum.MemoryWriteTraceEntry write : writes) {
            writesByProgramCounter.merge(write.programCounter(), 1, Integer::sum);
            firstWriteByProgramCounter.putIfAbsent(write.programCounter(), write);
        }
        List<Map.Entry<Integer, Integer>> topProgramCounters = new ArrayList<>(writesByProgramCounter.entrySet());
        topProgramCounters.sort(Map.Entry.<Integer, Integer>comparingByValue()
                .reversed()
                .thenComparing(Map.Entry.comparingByKey()));

        StringBuilder result = new StringBuilder("{\"success\": true,\"frame_result\": ")
                .append(frameResult)
                .append(String.format(",\"range\": \"0x%04X-0x%04X\",\"memory_writes\": %d,\"dropped\": %d,\"top_program_counters\": [",
                        start,
                        start + rangeLength - 1,
                        writes.size(),
                        dropped));
        for (int index = 0; index < Math.min(32, topProgramCounters.size()); index++) {
            if (index > 0) {
                result.append(',');
            }
            Map.Entry<Integer, Integer> entry = topProgramCounters.get(index);
            Spectrum.MemoryWriteTraceEntry firstWrite = firstWriteByProgramCounter.get(entry.getKey());
            result.append(String.format(
                    "{\"pc\": \"0x%04X\",\"writes\": %d,\"first_address\": \"0x%04X\",\"first_value\": \"0x%02X\",\"hl\": \"0x%04X\",\"de\": \"0x%04X\",\"bc\": \"0x%04X\"}",
                    entry.getKey(),
                    entry.getValue(),
                    firstWrite.address(),
                    firstWrite.value(),
                    firstWrite.hl(),
                    firstWrite.de(),
                    firstWrite.bc()));
        }
        return result.append("]}").toString();
    }

    // =========================================================================
    // Helpers
    // =========================================================================

    private static int parseBorderMode(String borderSize) {
        String normalized = borderSize == null ? "" : borderSize.trim().toLowerCase(Locale.ROOT);
        if (normalized.isEmpty()) {
            return 0;
        }
        return switch (normalized) {
            case "none", "0" -> 0;
            case "standard", "1" -> 1;
            case "full", "2" -> 2;
            case "huge", "3" -> 3;
            default -> throw new IllegalArgumentException(
                    "Unsupported border_size '" + borderSize + "'; use none, standard, full, or huge");
        };
    }

    /**
     * Parses an address string, supporting both decimal and hex (0x prefix).
     */
    private static int parseAddress(String addr) {
        if (addr == null) {
            throw new IllegalArgumentException("address is required");
        }
        if (addr.startsWith("0x") || addr.startsWith("0X")) {
            return Integer.parseInt(addr.substring(2), 16);
        }
        return Integer.parseInt(addr);
    }

    private static int parseWord(String value) {
        int address = parseAddress(value);
        if (address < 0 || address > 0xffff) {
            throw new IllegalArgumentException("value outside 16-bit range");
        }
        return address;
    }
}
