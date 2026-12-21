package mcp;

import configuration.JSpeccySettings;
import lombok.extern.slf4j.Slf4j;
import machine.Keyboard;
import machine.MachineTypes;
import machine.Memory;
import machine.Spectrum;
import snapshots.SnapshotException;
import snapshots.SnapshotFile;
import snapshots.SnapshotFactory;
import snapshots.SpectrumState;
import snapshots.Z80State;
import utilities.Tape;
import z80core.Z80;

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

/**
 * MCP tool implementations for the ZX Spectrum emulator.
 * Each public method corresponds to an MCP tool registered by {@link jspeccy.JSpeccyMcpCommand}.
 * <p>
 * All methods synchronize on the Spectrum instance for thread safety during active emulation.
 * Created as a bean by {@link JSpeccyMcpConfiguration}, not via component scanning.
 */
@Slf4j
public class JSpeccyMcpTools {

    private static final int KEY_RELEASE_FRAMES = 5;

    private final Spectrum spectrum;
    private final JSpeccySettings settings;
    private long tapeAutoPlayGeneration;

    /** Creates the tool facade for the shared emulator and its configuration. */
    public JSpeccyMcpTools(Spectrum spectrum, JSpeccySettings settings) {
        this.spectrum = spectrum;
        this.settings = settings;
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
        synchronized (spectrum) {
            Z80 z80 = spectrum.getZ80();
            Z80State state = z80.getZ80State();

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
                    state.getRegPC(),
                    state.getRegSP(),
                    (state.getRegH() << 8) | state.getRegL(),
                    (state.getRegD() << 8) | state.getRegE(),
                    (state.getRegB() << 8) | state.getRegC(),
                    (state.getRegA() << 8) | state.getRegF(),
                    state.getRegIX(),
                    state.getRegIY(),
                    state.getRegI(),
                    state.getRegR(),
                    formatFlags(state.getRegF()),
                    state.isIFF1(),
                    state.isIFF2(),
                    state.isHalted(),
                    state.getIM().ordinal(),
                    spectrum.getSpectrumModel().name()
            );
        }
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

        synchronized (spectrum) {
            byte[] data = new byte[len];
            for (int i = 0; i < len; i++) {
                data[i] = spectrum.getMemory().readByte(addr + i);
            }

            StringBuilder sb = new StringBuilder();
            sb.append("{\"address\": \"0x").append(String.format("%04X", addr));
            sb.append("\",\"length\": ").append(len);
            sb.append(",\"data\": \"").append(HexFormat.of().formatHex(data));
            sb.append("\"}");
            return sb.toString();
        }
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

        synchronized (spectrum) {
            Memory memory = spectrum.getMemory();
            for (int i = 0; i < bytes.length; i++) {
                if (!memory.isWritable(addr + i)) {
                    return errorJson(String.format("memory at 0x%04X is not writable", addr + i));
                }
            }
            boolean screenModified = false;
            for (int i = 0; i < bytes.length; i++) {
                screenModified |= memory.isScreenByteModified(addr + i, bytes[i]);
                memory.writeByte(addr + i, bytes[i]);
            }
            if (screenModified) {
                spectrum.invalidateScreen(false);
            }
        }

        return String.format("{\"address\": \"0x%04X\",\"bytes_written\": %d}", addr, bytes.length);
    }

    // =========================================================================
    // Snapshots
    // =========================================================================

    /**
     * Loads a snapshot file (.sna, .z80, .szx, .sp).
     *
     * @param filePath path to the snapshot file
     * @return JSON string with result
     */
    public String loadSnapshot(String filePath) {
        File file = new File(filePath);
        if (!file.exists()) {
            return errorJson("File not found: " + filePath);
        }

        try {
            SnapshotFile snap = SnapshotFactory.getSnapshot(file);
            SpectrumState state = snap.load(file);

            synchronized (spectrum) {
                tapeAutoPlayGeneration++;
                spectrum.stopEmulation();
                spectrum.setSpectrumState(state);
            }

            log.info("Loaded snapshot: {}", filePath);
            return String.format(
                    "{\"success\": true,\"file\": %s,\"model\": \"%s\"}",
                    quoteJson(filePath), state.getSpectrumModel().name());
        } catch (SnapshotException e) {
            log.warn("Failed to load snapshot: {} ({})", filePath, e.getMessage());
            return errorJson(e.getMessage());
        } catch (IllegalArgumentException e) {
            return "{\"success\": false,\"error\": \"Unknown format. Use .sna, .z80, .szx, or .sp\"}";
        }
    }

    /**
     * Saves the current state as a snapshot file selected by its extension.
     *
     * @param filePath path for the saved snapshot
     * @return JSON string with result
     */
    public String saveSnapshot(String filePath) {
        File file = new File(filePath);
        try {
            SnapshotFile snap = SnapshotFactory.getSnapshot(file);
            SpectrumState state;
            synchronized (spectrum) {
                state = spectrum.getSpectrumState();
            }
            snap.save(file, state);
            log.info("Saved snapshot: {}", filePath);
            return String.format("{\"success\": true,\"file\": %s}", quoteJson(filePath));
        } catch (SnapshotException e) {
            log.error("Failed to save snapshot: {}", filePath, e);
            return errorJson(e.getMessage());
        } catch (IllegalArgumentException e) {
            return "{\"success\": false,\"error\": \"Unknown format. Use .sna, .z80, .szx, or .sp\"}";
        }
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

    /** Loads a tape, optionally selecting a hardware model first. */
    public String loadTape(String filePath, String model) {
        File file = new File(filePath);
        if (!file.exists()) {
            return errorJson("File not found: " + filePath);
        }

        MachineTypes requestedModel = null;
        if (model != null && !model.isBlank()) {
            try {
                requestedModel = MachineTypes.valueOf(model.trim().toUpperCase(Locale.ROOT));
            } catch (IllegalArgumentException e) {
                return errorJson("Invalid model: " + model);
            }
        }
        Tape tape = spectrum.getTape();
        synchronized (spectrum) {
            if (requestedModel != null && requestedModel != spectrum.getSpectrumModel()) {
                setModel(requestedModel.name());
            }
            long generation = ++tapeAutoPlayGeneration;
            spectrum.cancelAutoLoadTape();
            if (tape.isTapePlaying()) {
                tape.stop();
            }
            tape.eject();
            boolean ok = tape.insert(file);
            if (ok) {
                log.info("Loaded tape: {}", filePath);
                String extension = file.getName().toLowerCase(Locale.ROOT);
                if (settings.getTapeSettings().isAutoLoadTape()
                        && (extension.endsWith(".tap") || extension.endsWith(".tzx"))) {
                    int initialBlock = tape.getSelectedBlock();
                    spectrum.autoLoadTape();
                    if (spectrum.isPaused()) {
                        spectrum.startEmulation();
                    }
                    startTapePlaybackAfterBootstrap(file, tape, initialBlock, generation);
                    return String.format("{\"success\": true,\"file\": %s,\"loading\": \"fast\"}", quoteJson(filePath));
                }
                return String.format("{\"success\": true,\"file\": %s}", quoteJson(filePath));
            } else {
                return "{\"success\": false,\"error\": \"Failed to insert tape\"}";
            }
        }
    }

    private void startTapePlaybackAfterBootstrap(File file, Tape tape, int initialBlock, long generation) {
        Thread autoPlayThread = new Thread(() -> {
            long deadline = System.nanoTime() + 30_000_000_000L;
            while (System.nanoTime() < deadline) {
                synchronized (spectrum) {
                    if (tapeAutoPlayGeneration != generation
                            || spectrum.getTape() != tape
                            || !file.equals(tape.getTapeFilename())
                            || tape.isTapePlaying()) {
                        return;
                    }
                    int pc = spectrum.getZ80().getRegPC();
                    boolean waitingForTape = pc >= 0x05e0 && pc <= 0x0605
                            && spectrum.getMemory().isSpectrumRom();
                    if (!spectrum.isPaused()
                            && tape.getSelectedBlock() > initialBlock
                            && (pc >= 0x4000 || waitingForTape)) {
                        tape.play(true);
                        return;
                    }
                }
                try {
                    Thread.sleep(10);
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                    return;
                }
            }
        }, "SpectrumMcpTapeAutoPlay");
        autoPlayThread.setDaemon(true);
        autoPlayThread.start();
    }

    /**
     * Starts playing the loaded tape.
     *
     * @return JSON string with result
     */
    public String playTape() {
        Tape tape = spectrum.getTape();
        synchronized (spectrum) {
            tapeAutoPlayGeneration++;
            if (!tape.isTapeReady()) {
                return "{\"success\": false,\"error\": \"No tape loaded or tape already playing\"}";
            }
            if (tape.isAtEnd()) {
                return "{\"success\": false,\"error\": \"Tape is at the end; reload it to rewind\"}";
            }
            boolean ok = tape.play(true);
            if (ok) {
                if (spectrum.isPaused()) {
                    spectrum.startEmulation();
                }
                return "{\"success\": true,\"message\": \"Tape playback started\"}";
            }
            return "{\"success\": false,\"error\": \"Failed to play tape\"}";
        }
    }

    /**
     * Stops tape playback.
     *
     * @return JSON string with result
     */
    public String stopTape() {
        Tape tape = spectrum.getTape();
        synchronized (spectrum) {
            tapeAutoPlayGeneration++;
            spectrum.cancelAutoLoadTape();
            tape.stop();
            return "{\"success\": true,\"message\": \"Tape playback stopped\"}";
        }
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

        synchronized (spectrum) {
            boolean ok = spectrum.insertIF2Rom(file);
            if (ok) {
                log.info("Inserted IF2 ROM: {}", filePath);
                return String.format("{\"success\": true,\"file\": %s}", quoteJson(filePath));
            } else {
                return "{\"success\": false,\"error\": \"Failed to insert ROM\"}";
            }
        }
    }

    /**
     * Ejects the IF2 ROM cartridge.
     *
     * @return JSON string with result
     */
    public String ejectRom() {
        synchronized (spectrum) {
            spectrum.ejectIF2Rom();
            return "{\"success\": true,\"message\": \"IF2 ROM ejected\"}";
        }
    }

    /**
     * Checks if an IF2 ROM is currently inserted.
     *
     * @return JSON string with insertion status
     */
    public String isRomInserted() {
        synchronized (spectrum) {
            return String.format("{\"inserted\": %b}", spectrum.isIF2RomInserted());
        }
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
        synchronized (spectrum) {
            spectrum.startEmulation();
            return "{\"success\": true,\"paused\": false}";
        }
    }

    /**
     * Pauses emulation.
     *
     * @return JSON string with result
     */
    public String pauseEmulation() {
        synchronized (spectrum) {
            spectrum.stopEmulation();
            return "{\"success\": true,\"paused\": true}";
        }
    }

    /**
     * Resets the Spectrum (soft reset).
     *
     * @return JSON string with result
     */
    public String reset() {
        synchronized (spectrum) {
            tapeAutoPlayGeneration++;
            spectrum.stopEmulation();
            spectrum.resetImmediately();
            return "{\"success\": true,\"message\": \"Spectrum reset\"}";
        }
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
     * @param frameCount number of frames to hold the key (1-1000)
     * @return JSON string with the result
     */
    public String pressKey(String keyName, String frameCount) {
        final int frames;
        try {
            frames = Integer.parseInt(frameCount);
        } catch (NumberFormatException e) {
            return "{\"success\": false,\"error\": \"frames must be an integer\"}";
        }
        if (frames < 1 || frames > 1000) {
            return "{\"success\": false,\"error\": \"frames must be between 1 and 1000\"}";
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
     * @param frameCount number of frames to advance (1-1000)
     * @return JSON string with the result
     */
    public String advanceFrames(String frameCount) {
        final int frames;
        try {
            frames = Integer.parseInt(frameCount);
        } catch (NumberFormatException e) {
            return "{\"success\": false,\"error\": \"frames must be an integer\"}";
        }
        if (frames < 1 || frames > 1000) {
            return "{\"success\": false,\"error\": \"frames must be between 1 and 1000\"}";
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
     * @param frameCount number of frames to hold the key (1-1000)
     * @return JSON string with the most frequent screen-writing instruction addresses
     */
    public String traceScreenWrites(String keyName, String frameCount) {
        synchronized (spectrum) {
            spectrum.startScreenWriteTrace();
        }
        String keyResult;
        List<Spectrum.ScreenWriteTraceEntry> writes;
        long dropped;
        try {
            keyResult = "NONE".equalsIgnoreCase(keyName)
                    ? advanceFrames(frameCount)
                    : pressKey(keyName, frameCount);
        } finally {
            synchronized (spectrum) {
                writes = spectrum.stopScreenWriteTrace();
                dropped = spectrum.getScreenWriteTraceDropped();
            }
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
        synchronized (spectrum) {
            Tape tape = spectrum.getTape();
            return String.format(
                    "{\"paused\": %b,\"model\": \"%s\",\"tape_playing\": %b,\"tape_ready\": %b,\"tape_block\": %d,\"tape_blocks\": %d,\"tape_at_end\": %b,\"frames\": %d}",
                    spectrum.isPaused(),
                    spectrum.getSpectrumModel().name(),
                    tape.isTapePlaying(),
                    tape.isTapeReady(),
                    tape.getSelectedBlock(),
                    tape.getBlockCount(),
                    tape.isAtEnd(),
                    spectrum.getClock().getFrames()
            );
        }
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
        synchronized (spectrum) {
            spectrum.setMcpBreakpoint(addr);
            log.info("Breakpoint set at 0x{}", String.format("%04X", addr));
            return String.format("{\"success\": true,\"address\": \"0x%04X\"}", addr);
        }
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
        synchronized (spectrum) {
            spectrum.clearMcpBreakpoint(addr);
            log.info("Breakpoint cleared at 0x{}", String.format("%04X", addr));
            return String.format("{\"success\": true,\"address\": \"0x%04X\"}", addr);
        }
    }

    /** Returns the register snapshot captured at the last breakpoint, or reports that none was hit. */
    public String getBreakpointHit() {
        Spectrum.DebugBreakpointHit hit = spectrum.getMcpBreakpointHit();
        if (hit == null) {
            return "{\"success\": true,\"hit\": false}";
        }
        Z80State state = hit.cpuState();
        return String.format(
                "{\"success\": true,\"hit\": true,\"address\": \"0x%04X\",\"opcode\": \"0x%02X\","
                        + "\"af\": \"0x%04X\",\"hl\": \"0x%04X\",\"de\": \"0x%04X\",\"bc\": \"0x%04X\","
                        + "\"sp\": \"0x%04X\",\"ix\": \"0x%04X\",\"iy\": \"0x%04X\",\"i\": \"0x%02X\",\"r\": \"0x%02X\","
                        + "\"af_alt\": \"0x%04X\",\"bc_alt\": \"0x%04X\",\"de_alt\": \"0x%04X\",\"hl_alt\": \"0x%04X\","
                        + "\"memptr\": \"0x%04X\",\"flags\": \"%s\",\"iff1\": %b,\"iff2\": %b,\"int_line\": %b,"
                        + "\"nmi\": %b,\"pending_ei\": %b,\"halted\": %b,\"im\": %d}",
                hit.address(),
                hit.opcode(),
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

        synchronized (spectrum) {
            if (!spectrum.isPaused()) {
                return "{\"success\": false,\"error\": \"pause emulation before invoking a routine\"}";
            }

            Z80 z80 = spectrum.getZ80();
            Memory memory = spectrum.getMemory();
            Z80State savedState = z80.getZ80State();
            int entrySp = spValue == null ? savedState.getRegSP() & 0xffff : spValue;
            int stackStart = entrySp - 258;
            if (stackStart < 0x4000 || entrySp + 67 > 0xffff) {
                return "{\"success\": false,\"error\": \"current stack is too close to ROM for a safe subroutine call\"}";
            }

            Memory.WritableRange stackBackup = memory.captureWritableRange(stackStart, 326);
            if (stackBackup == null) {
                return "{\"success\": false,\"error\": \"subroutine stack must be writable\"}";
            }
            long originalFrames = spectrum.getClock().getFrames();
            int originalTstates = spectrum.getClock().getTstates();
            int originalTimeout = Math.max(0, spectrum.getClock().getTimeout());
            int frameTstates = spectrum.getSpectrumModel().tstatesFrame;
            int stackPointer = entrySp;
            int instructionsExecuted = 0;
            int decoderSteps = 0;
            int decoderStepLimit = instructionLimit * 16 + 0x10000;
            long callFrames = originalFrames;
            boolean returned = false;
            int savedExecutionBreakpoint = z80.getExecutionBreakpoint();
            int savedPrefix = z80.getPendingPrefixOpcode();
            int savedInstructionAddress = z80.getInstructionAddress();
            int returnAddress = 0xffff;
            List<Spectrum.MemoryReadTraceEntry> memoryReads = List.of();
            List<Spectrum.MemoryWriteTraceEntry> memoryWrites = List.of();
            long readsDropped;
            long writesDropped;

            spectrum.startMemoryReadTrace(traceStart, traceLength);
            spectrum.startMemoryWriteTrace(traceStart, traceLength);
            try {
                memory.writeByte(stackPointer, (byte) returnAddress);
                memory.writeByte(stackPointer + 1, (byte) (returnAddress >>> 8));
                int argumentAddress = stackPointer + 2;
                for (int argument : stackArgumentValues) {
                    memory.writeByte(argumentAddress, (byte) argument);
                    memory.writeByte(argumentAddress + 1, (byte) (argument >>> 8));
                    argumentAddress += 2;
                }

                Z80State callState = copyZ80State(savedState);
                callState.setRegPC(targetAddress);
                callState.setRegSP(stackPointer);
                callState.setHalted(false);
                if (afValue != null) {
                    callState.setRegA(afValue >>> 8);
                    callState.setRegF(afValue & 0xff);
                }
                if (bcValue != null) {
                    callState.setRegB(bcValue >>> 8);
                    callState.setRegC(bcValue & 0xff);
                }
                if (deValue != null) {
                    callState.setRegD(deValue >>> 8);
                    callState.setRegE(deValue & 0xff);
                }
                if (hlValue != null) {
                    callState.setRegH(hlValue >>> 8);
                    callState.setRegL(hlValue & 0xff);
                }
                if (ixValue != null) {
                    callState.setRegIX(ixValue);
                }
                if (iyValue != null) {
                    callState.setRegIY(iyValue);
                }
                z80.setExecutionBreakpoint(-1);
                z80.restoreInstructionContext(0, targetAddress);
                z80.setZ80State(callState);
                spectrum.getClock().restore(originalFrames, 0);

                while (instructionsExecuted < instructionLimit && decoderSteps < decoderStepLimit) {
                    if (z80.getRegPC() == returnAddress && z80.getPendingPrefixOpcode() == 0) {
                        break;
                    }
                    if (spectrum.getClock().getTstates() >= frameTstates - 64) {
                        callFrames++;
                        spectrum.getClock().restore(callFrames, 0);
                    }
                    int statesLimit = spectrum.getClock().getTstates() + 1;
                    z80.execute(statesLimit);
                    decoderSteps++;
                    if (z80.getPendingPrefixOpcode() == 0) {
                        instructionsExecuted++;
                    }
                }
                returned = z80.getRegPC() == returnAddress && z80.getPendingPrefixOpcode() == 0
                        && z80.getLastReturnStackPointer() == stackPointer;
            } finally {
                memoryReads = spectrum.stopMemoryReadTrace();
                memoryWrites = spectrum.stopMemoryWriteTrace();
                readsDropped = spectrum.getMemoryReadTraceDropped();
                writesDropped = spectrum.getMemoryWriteTraceDropped();
                stackBackup.restore();
                spectrum.invalidateScreen(false);
                z80.setZ80State(savedState);
                z80.restoreInstructionContext(savedPrefix, savedInstructionAddress);
                spectrum.getClock().restore(originalFrames, originalTstates, originalTimeout);
                z80.setExecutionBreakpoint(savedExecutionBreakpoint);
            }

            Map<Integer, Integer> writesByProgramCounter = new HashMap<>();
            Map<Integer, Spectrum.MemoryWriteTraceEntry> firstWriteByProgramCounter = new HashMap<>();
            Map<Integer, Integer> readsByProgramCounter = new HashMap<>();
            Map<Integer, Integer> firstReadAddressByProgramCounter = new HashMap<>();
            for (Spectrum.MemoryReadTraceEntry read : memoryReads) {
                readsByProgramCounter.merge(read.programCounter(), 1, Integer::sum);
                firstReadAddressByProgramCounter.putIfAbsent(read.programCounter(), read.address());
            }
            for (Spectrum.MemoryWriteTraceEntry write : memoryWrites) {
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

            StringBuilder result = new StringBuilder(String.format(
                    "{\"success\": %b,\"returned\": %b,\"address\": \"0x%04X\",\"instructions\": %d,\"frames\": %d,\"trace_start\": \"0x%04X\",\"trace_length\": %d,\"memory_reads\": %d,\"reads_dropped\": %d,\"top_read_program_counters\": [",
                    returned,
                    returned,
                    targetAddress,
                    instructionsExecuted,
                    callFrames - originalFrames,
                    traceStart,
                    traceLength,
                    memoryReads.size(),
                    readsDropped));
            for (int index = 0; index < Math.min(32, topReadProgramCounters.size()); index++) {
                if (index > 0) {
                    result.append(',');
                }
                Map.Entry<Integer, Integer> entry = topReadProgramCounters.get(index);
                result.append(String.format(
                        "{\"pc\": \"0x%04X\",\"reads\": %d,\"first_address\": \"0x%04X\"}",
                        entry.getKey(),
                        entry.getValue(),
                        firstReadAddressByProgramCounter.get(entry.getKey())));
            }
            result.append("],\"memory_writes\": ").append(memoryWrites.size())
                    .append(",\"writes_dropped\": ").append(writesDropped)
                    .append(",\"top_program_counters\": [");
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

    private static Z80State copyZ80State(Z80State state) {
        Z80State copy = new Z80State();
        copy.setRegAF(state.getRegAF());
        copy.setRegBC(state.getRegBC());
        copy.setRegDE(state.getRegDE());
        copy.setRegHL(state.getRegHL());
        copy.setRegAFx(state.getRegAFx());
        copy.setRegBCx(state.getRegBCx());
        copy.setRegDEx(state.getRegDEx());
        copy.setRegHLx(state.getRegHLx());
        copy.setRegPC(state.getRegPC());
        copy.setRegSP(state.getRegSP());
        copy.setRegIX(state.getRegIX());
        copy.setRegIY(state.getRegIY());
        copy.setRegI(state.getRegI());
        copy.setRegR(state.getRegR());
        copy.setMemPtr(state.getMemPtr());
        copy.setHalted(state.isHalted());
        copy.setIFF1(state.isIFF1());
        copy.setIFF2(state.isIFF2());
        copy.setIM(state.getIM());
        copy.setINTLine(state.isINTLine());
        copy.setPendingEI(state.isPendingEI());
        copy.setNMI(state.isNMI());
        copy.setFlagQ(state.isFlagQ());
        return copy;
    }

    /**
     * Changes the Spectrum hardware model.
     *
     * @param model model name (SPECTRUM48K, SPECTRUM128K, SPECTRUM16K, SPECTRUMPLUS3)
     * @return JSON string with result
     */
    public String setModel(String model) {
        try {
            MachineTypes mt = MachineTypes.valueOf(model.toUpperCase(Locale.ROOT));
            synchronized (spectrum) {
                if (spectrum.getSpectrumModel() == mt) {
                    return String.format("{\"success\": true,\"message\": \"Already model %s\"}", model);
                }
                tapeAutoPlayGeneration++;
                spectrum.stopEmulation();
                spectrum.selectHardwareModel(mt);
                spectrum.resetImmediately();
                spectrum.startEmulation();
                return String.format("{\"success\": true,\"model\": \"%s\"}", model);
            }
        } catch (IllegalArgumentException e) {
            return "{\"success\": false,\"error\": \"Valid models: SPECTRUM48K, SPECTRUM128K, SPECTRUM16K, SPECTRUMPLUS3\"}";
        }
    }

    // =========================================================================
    // Screen
    // =========================================================================

    private static final int CHARS_VARIABLE = 0x5C36;
    private static final int UDG_VARIABLE = 0x5C7B;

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
        synchronized (spectrum) {
            Memory memory = spectrum.getMemory();
            int[] scrAddr = spectrum.getScrAddr();
            int[] scr2attr = spectrum.getScr2attr();
            Map<Long, Character> glyphs = readScreenGlyphs(memory);

            StringBuilder lines = new StringBuilder("[");
            for (int row = 0; row < 24; row++) {
                if (row > 0) lines.append(",");
                if (!textOnly) lines.append("[");
                StringBuilder text = textOnly ? new StringBuilder(32) : null;
                for (int col = 0; col < 32; col++) {
                    if (!textOnly && col > 0) lines.append(",");

                    long glyph = 0;
                    for (int scanLine = 0; scanLine < 8; scanLine++) {
                        int address = scrAddr[(row << 3) + scanLine] + col;
                        glyph = (glyph << 8) | (memory.readScreenByte(address & 0x1fff) & 0xffL);
                    }

                    char character = glyphs.getOrDefault(glyph, '?');
                    if (textOnly) {
                        text.append(character);
                        continue;
                    }

                    int charAddress = scrAddr[row << 3] + col;
                    int attrAddress = scr2attr[charAddress & 0x1fff];
                    int attr = memory.readScreenByte(attrAddress) & 0xff;
                    boolean bright = (attr & 0x40) != 0;
                    int ink = (attr & 0x07) | (bright ? 0x08 : 0x00);
                    int paper = ((attr >>> 3) & 0x07) | (bright ? 0x08 : 0x00);
                    lines.append("{");
                    lines.append("\"ch\": ");
                    appendJsonString(lines, character);
                    lines.append(",");
                    lines.append("\"ink\": ").append(ink).append(",");
                    lines.append("\"paper\": ").append(paper).append(",");
                    lines.append("\"bright\": ").append(bright);
                    lines.append("}");
                }
                if (textOnly) {
                    appendJsonString(lines, text);
                } else {
                    lines.append("]");
                }
            }
            lines.append("]");
            return textOnly ? "{\"lines\": " + lines + "}" : "{\"rows\": " + lines + "}";
        }
    }

    /** Reads the active Spectrum character set and UDG glyphs through their system variables. */
    private static Map<Long, Character> readScreenGlyphs(Memory memory) {
        int charsBase = readWord(memory, CHARS_VARIABLE);
        int udgBase = readWord(memory, UDG_VARIABLE);
        Map<Long, Character> glyphs = new HashMap<>(192);
        boolean pagedOutBasicFont = charsBase == 0x3c00 && memory.isBasicRomPagedOut();

        for (int code = 0x20; code <= 0x7f; code++) {
            long glyph = 0;
            for (int row = 0; row < 8; row++) {
                int address = (charsBase + code * 8 + row) & 0xffff;
                glyph = (glyph << 8) | ((pagedOutBasicFont
                        ? memory.readBasicRomByte(address) : memory.readByte(address)) & 0xffL);
            }
            char character = code == 0x7f ? '©' : (char) code;
            glyphs.putIfAbsent(glyph, character);
            glyphs.putIfAbsent(~glyph, character);
        }
        for (int code = 0x90; code <= 0xa4; code++) {
            long glyph = readGlyph(memory, udgBase + (code - 0x90) * 8);
            glyphs.putIfAbsent(glyph, '?');
            glyphs.putIfAbsent(~glyph, '?');
        }
        return glyphs;
    }

    private static int readWord(Memory memory, int address) {
        int low = memory.readByte(address & 0xffff) & 0xff;
        int high = memory.readByte((address + 1) & 0xffff) & 0xff;
        return low | (high << 8);
    }

    private static long readGlyph(Memory memory, int address) {
        long glyph = 0;
        for (int row = 0; row < 8; row++) {
            glyph = (glyph << 8) | (memory.readByte((address + row) & 0xffff) & 0xffL);
        }
        return glyph;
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
        BufferedImage capture;
        synchronized (spectrum) {
            capture = spectrum.captureScreenMemory(requestedBorderMode);
        }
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

        synchronized (spectrum) {
            spectrum.startMemoryReadTrace(start, rangeLength);
        }
        String frameResult;
        List<Spectrum.MemoryReadTraceEntry> reads;
        long dropped;
        try {
            frameResult = "NONE".equalsIgnoreCase(keyName)
                    ? advanceFrames(frameCount)
                    : pressKey(keyName, frameCount);
        } finally {
            synchronized (spectrum) {
                reads = spectrum.stopMemoryReadTrace();
                dropped = spectrum.getMemoryReadTraceDropped();
            }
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

        synchronized (spectrum) {
            spectrum.startMemoryWriteTrace(start, rangeLength);
        }
        String frameResult;
        List<Spectrum.MemoryWriteTraceEntry> writes;
        long dropped;
        try {
            frameResult = "NONE".equalsIgnoreCase(keyName)
                    ? advanceFrames(frameCount)
                    : pressKey(keyName, frameCount);
        } finally {
            synchronized (spectrum) {
                writes = spectrum.stopMemoryWriteTrace();
                dropped = spectrum.getMemoryWriteTraceDropped();
            }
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
