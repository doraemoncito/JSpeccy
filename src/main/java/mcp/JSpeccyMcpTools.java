package mcp;

import configuration.JSpeccySettings;
import lombok.extern.slf4j.Slf4j;
import machine.MachineTypes;
import machine.Spectrum;
import snapshots.SnapshotException;
import snapshots.SnapshotFile;
import snapshots.SnapshotFactory;
import snapshots.SpectrumState;
import snapshots.Z80State;
import utilities.Tape;
import z80core.Z80;

import javax.imageio.ImageIO;
import java.awt.event.KeyEvent;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Base64;
import java.util.HexFormat;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * MCP tool implementations for the ZX Spectrum emulator.
 * Each public method corresponds to an MCP tool registered by {@link jspeccy.JSpeccyMcpCommand}.
 *
 * All methods synchronize on the Spectrum instance for thread safety during active emulation.
 * Created as a bean by {@link JSpeccyMcpConfiguration}, not via component scanning.
 */
@Slf4j
public class JSpeccyMcpTools {

    private final Spectrum spectrum;
    private final JSpeccySettings settings;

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
        int addr = parseAddress(address);
        int len = Math.min(Integer.parseInt(length), 256);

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
        int addr = parseAddress(address);
        byte[] bytes = HexFormat.of().parseHex(data);

        synchronized (spectrum) {
            for (int i = 0; i < bytes.length; i++) {
                spectrum.getMemory().writeByte(addr + i, bytes[i]);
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
            return String.format("{\"success\": false,\"error\": \"File not found: %s\"}", filePath);
        }

        try {
            SnapshotFile snap = SnapshotFactory.getSnapshot(file);
            SpectrumState state = snap.load(file);

            synchronized (spectrum) {
                spectrum.stopEmulation();
                spectrum.setSpectrumState(state);
            }

            log.info("Loaded snapshot: {}", filePath);
            return String.format(
                    "{\"success\": true,\"file\": \"%s\",\"model\": \"%s\"}",
                    filePath, state.getSpectrumModel().name());
        } catch (SnapshotException e) {
            log.warn("Failed to load snapshot: {} ({})", filePath, e.getMessage());
            return String.format("{\"success\": false,\"error\": \"%s\"}", e.getMessage().replace("\"", "\\\""));
        }
    }

    /**
     * Saves the current state as a snapshot file (.sna by default).
     *
     * @param filePath path for the saved snapshot
     * @return JSON string with result
     */
    public String saveSnapshot(String filePath) {
        File file = new File(filePath);
        try {
            SnapshotFile snap = SnapshotFactory.getSnapshot(file);
            synchronized (spectrum) {
                snap.save(file, spectrum.getSpectrumState());
            }
            log.info("Saved snapshot: {}", filePath);
            return String.format("{\"success\": true,\"file\": \"%s\"}", filePath);
        } catch (SnapshotException e) {
            log.error("Failed to save snapshot: {}", filePath, e);
            return String.format("{\"success\": false,\"error\": \"%s\"}", e.getMessage().replace("\"", "\\\""));
        } catch (IllegalArgumentException e) {
            return String.format("{\"success\": false,\"error\": \"Unknown format. Use .sna, .z80, .szx, or .sp\"}");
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
        File file = new File(filePath);
        if (!file.exists()) {
            return String.format("{\"success\": false,\"error\": \"File not found: %s\"}", filePath);
        }

        Tape tape = spectrum.getTape();
        synchronized (spectrum) {
            tape.eject();
            boolean ok = tape.insert(file);
            if (ok) {
                log.info("Loaded tape: {}", filePath);
                return String.format("{\"success\": true,\"file\": \"%s\"}", filePath);
            } else {
                return "{\"success\": false,\"error\": \"Failed to insert tape\"}";
            }
        }
    }

    /**
     * Starts playing the loaded tape.
     *
     * @return JSON string with result
     */
    public String playTape() {
        Tape tape = spectrum.getTape();
        synchronized (spectrum) {
            if (!tape.isTapeReady()) {
                return "{\"success\": false,\"error\": \"No tape loaded or tape already playing\"}";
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
            return String.format("{\"success\": false,\"error\": \"File not found: %s\"}", filePath);
        }

        synchronized (spectrum) {
            boolean ok = spectrum.insertIF2Rom(file);
            if (ok) {
                log.info("Inserted IF2 ROM: {}", filePath);
                return String.format("{\"success\": true,\"file\": \"%s\"}", filePath);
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
            spectrum.stopEmulation();
            spectrum.reset();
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
            spectrum.drawFrame();
            return String.format("{\"success\": true,\"frames\": %d}", spectrum.getClock().getFrames());
        }
    }

    /**
     * Presses a keyboard key while the emulator advances a bounded number of frames.
     *
     * @param keyName key name such as LEFT, RIGHT, UP, DOWN, SPACE, ENTER, or a single letter/digit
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
        final int keyCode;
        try {
            keyCode = parseKeyCode(keyName);
        } catch (IllegalArgumentException e) {
            return "{\"success\": false,\"error\": \"" + e.getMessage() + "\"}";
        }

        var keyboard = spectrum.getKeyboard();
        boolean wasRunning;
        long firstFrame;
        int keyboardPortState;
        synchronized (spectrum) {
            wasRunning = !spectrum.isPaused();
            firstFrame = spectrum.getClock().getFrames();
            keyboard.setKeyPressed(keyCode, true);
            keyboardPortState = keyboard.readKeyboardPort(0x00ff, false);
            if (!wasRunning) {
                spectrum.startEmulation();
            }
        }
        long deadline = System.nanoTime() + java.util.concurrent.TimeUnit.MILLISECONDS.toNanos(frames * 100L + 2000L);
        try {
            while (spectrum.getClock().getFrames() < firstFrame + frames && !spectrum.isPaused()) {
                if (System.nanoTime() >= deadline) {
                    return "{\"success\": false,\"error\": \"emulator did not advance frames before timeout\"}";
                }
                Thread.sleep(1);
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return "{\"success\": false,\"error\": \"interrupted while waiting for emulation frames\"}";
        } finally {
            synchronized (spectrum) {
                keyboard.setKeyPressed(keyCode, false);
                if (!wasRunning) {
                    spectrum.stopEmulation();
                }
            }
        }
        int framesAdvanced = (int) Math.min(frames, Math.max(0, spectrum.getClock().getFrames() - firstFrame));
        return String.format("{\"success\": true,\"key\": \"%s\",\"frames\": %d,\"keyboard_port\": \"0x%02X\"}",
                keyName.toUpperCase(), framesAdvanced, keyboardPortState);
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
        String error;
        try {
            error = waitForFrames(firstFrame + frames, frames);
        } finally {
            if (!wasRunning) {
                synchronized (spectrum) {
                    spectrum.stopEmulation();
                }
            }
        }
        if (error != null) {
            return error;
        }
        return String.format("{\"success\": true,\"frames\": %d}", frames);
    }

    /** Waits for the worker thread to reach a target frame, with a duration-scaled safety timeout. */
    private String waitForFrames(long targetFrame, int requestedFrames) {
        long timeoutMillis = requestedFrames * 100L + 2000L;
        long deadline = System.nanoTime() + java.util.concurrent.TimeUnit.MILLISECONDS.toNanos(timeoutMillis);
        try {
            while (spectrum.getClock().getFrames() < targetFrame) {
                if (System.nanoTime() >= deadline) {
                    return "{\"success\": false,\"error\": \"emulator did not advance frames before timeout\"}";
                }
                Thread.sleep(1);
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return "{\"success\": false,\"error\": \"interrupted while waiting for emulation frames\"}";
        }
        return null;
    }

    /** Maps supported MCP key names to AWT codes while rejecting unsupported multi-character input. */
    private static int parseKeyCode(String keyName) {
        if (keyName == null) {
            throw new IllegalArgumentException("key is required");
        }
        return switch (keyName.trim().toUpperCase()) {
            case "LEFT" -> KeyEvent.VK_LEFT;
            case "RIGHT" -> KeyEvent.VK_RIGHT;
            case "UP" -> KeyEvent.VK_UP;
            case "DOWN" -> KeyEvent.VK_DOWN;
            case "SPACE" -> KeyEvent.VK_SPACE;
            case "ENTER" -> KeyEvent.VK_ENTER;
            default -> {
                String key = keyName.trim();
                if (key.length() != 1 || key.charAt(0) > 0x7f || !Character.isLetterOrDigit(key.charAt(0))) {
                    throw new IllegalArgumentException("key must be an arrow, SPACE, ENTER, or one letter/digit");
                }
                yield KeyEvent.getExtendedKeyCodeForChar(Character.toUpperCase(key.charAt(0)));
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
        String keyResult = "NONE".equalsIgnoreCase(keyName)
                ? advanceFrames(frameCount)
                : pressKey(keyName, frameCount);
        List<Spectrum.ScreenWriteTraceEntry> writes;
        synchronized (spectrum) {
            writes = spectrum.stopScreenWriteTrace();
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
                    "{\"paused\": %b,\"model\": \"%s\",\"tape_playing\": %b,\"tape_ready\": %b,\"frames\": %d}",
                    spectrum.isPaused(),
                    spectrum.getSpectrumModel().name(),
                    tape.isTapePlaying(),
                    tape.isTapeReady(),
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
        int addr = parseAddress(address);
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
        int addr = parseAddress(address);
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
        return String.format(
                "{\"success\": true,\"hit\": true,\"address\": \"0x%04X\",\"opcode\": \"0x%02X\","
                        + "\"hl\": \"0x%04X\",\"de\": \"0x%04X\",\"bc\": \"0x%04X\",\"sp\": \"0x%04X\",\"ix\": \"0x%04X\"}",
                hit.address(),
                hit.opcode(),
                hit.hl(),
                hit.de(),
                hit.bc(),
                hit.sp(),
                hit.ix());
    }

    /**
     * Changes the Spectrum hardware model.
     *
     * @param model model name (SPECTRUM48K, SPECTRUM128K, SPECTRUM16K, SPECTRUMPLUS3)
     * @return JSON string with result
     */
    public String setModel(String model) {
        try {
            MachineTypes mt = MachineTypes.valueOf(model.toUpperCase());
            synchronized (spectrum) {
                if (spectrum.getSpectrumModel() == mt) {
                    return String.format("{\"success\": true,\"message\": \"Already model %s\"}", model);
                }
                spectrum.stopEmulation();
                spectrum.selectHardwareModel(mt);
                spectrum.reset();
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

    /**
     * ZX Spectrum character set to Unicode mapping.
     * The ZX Spectrum ROM charset layout:
     * - 0x00-0x1F: Special symbols (⌂, ◘, ◙, ◚, ■, ▲, etc.)
     * - 0x20-0x29: Digits 0-9
     * - 0x2A-0x3B: Punctuation !"#$%&'()*+,-./
     * - 0x3C-0x3F: :?@
     * - 0x40: Space
     * - 0x41-0x5F: Uppercase A-Z
     * - 0x60: Space (alternate)
     * - 0x61-0x7F: Lowercase a-z
     * - 0x80-0xFF: Inverse video variants (0x80 maps to 0x00, 0x81 to 0x01, etc.)
     */
    private static final char[] ZX_CHAR_MAP = createZxCharMap();

    /** Builds a 256-entry display map, including the Spectrum's inverse-video character range. */
    private static char[] createZxCharMap() {
        char[] map = new char[256];
        // Initialize all to '?' as fallback
        for (int i = 0; i < 256; i++) map[i] = '?';

        // 0x00-0x1F: Special symbols from ZX ROM charset
        // Reference: ZX Spectrum ROM character set (48K BASIC)
        map[0x00] = '\u2302'; // ⌂ (home symbol)
        map[0x01] = '\u25D0'; // ◘ (circle with vertical bar)
        map[0x02] = '\u25C9'; // ◙ (circle with dot)
        map[0x03] = '\u2593'; // Dark shade
        map[0x04] = '\u2588'; // Full block
        map[0x05] = '\u2592'; // Medium shade
        map[0x06] = '\u2591'; // Light shade
        map[0x07] = '\u2588'; // Full block
        map[0x08] = '\u2590'; // Left half block
        map[0x09] = '\u258C'; // Upper half block
        map[0x0A] = '\u2584'; // Lower half block
        map[0x0B] = '\u250C'; // Box drawing
        map[0x0C] = '\u2510';
        map[0x0D] = '\u2514';
        map[0x0E] = '\u2518';
        map[0x0F] = '\u2500'; // Horizontal line
        map[0x10] = '\u2502'; // Vertical line
        map[0x11] = '\u251C';
        map[0x12] = '\u2524';
        map[0x13] = '\u2534';
        map[0x14] = '\u252C';
        map[0x15] = '\u2504'; // Double horizontal
        map[0x16] = '\u250C'; // (duplicate box)
        map[0x17] = '\u2588'; // Full block
        map[0x18] = '\u2588'; // Full block
        map[0x19] = '\u2588'; // Full block
        map[0x1A] = '\u2588'; // Full block
        map[0x1B] = '\u2588'; // Full block
        map[0x1C] = '\u2588'; // Full block
        map[0x1D] = '\u2588'; // Full block
        map[0x1E] = '\u2303'; // ⌃ (break symbol)
        map[0x1F] = '\u00B0'; // ° (degree)

        // 0x20-0x29: Digits 0-9
        for (int i = 0x20; i <= 0x29; i++) {
            map[i] = (char) ('0' + (i - 0x20));
        }

        // 0x2A-0x3B: Punctuation !"#$%&'()*+,-./
        char[] punct = {'!', '"', '#', '$', '%', '&', '\'', '(', ')', '*', '+', ',', '-', '.', '/',};
        for (int i = 0; i < punct.length; i++) {
            map[0x2A + i] = punct[i];
        }

        // 0x3C-0x3F: :?@
        map[0x3C] = ':';
        map[0x3D] = '?';
        map[0x3E] = '@';
        map[0x3F] = ';';

        // 0x40: Space
        map[0x40] = ' ';

        // 0x41-0x5F: Uppercase A-Z
        for (int i = 0x41; i <= 0x5F; i++) {
            map[i] = (char) ('A' + (i - 0x41));
        }

        // 0x60: Space (alternate)
        map[0x60] = ' ';

        // 0x61-0x7F: Lowercase a-z
        for (int i = 0x61; i <= 0x7F; i++) {
            map[i] = (char) ('a' + (i - 0x61));
        }

        // 0x80-0xFF: Inverse video variants — map to their non-inverse equivalents
        for (int i = 0x80; i < 256; i++) {
            map[i] = map[i & 0x7F];
        }

        return map;
    }

    /**
     * Returns the screen content as a text grid.
     * Uses Spectrum's scrAddr table for correct address calculation on all models (48K/128K/+2/+3).
     * Uses readScreenByte() which handles bank switching for 128K models.
     *
     * @return JSON string with the 24x32 character grid and attributes
     */
    public String getScreenText() {
        synchronized (spectrum) {
            // Access Spectrum's scrAddr and scr2attr tables for correct address mapping
            // scrAddr has 192 entries indexed by scan line (0-191), where each character row
            // occupies 8 scan lines. For character row N, the base address is at scrAddr[N*8].
            // These tables are built by buildScreenTables48k() or buildScreenTables128k()
            // and handle the memory layout for each model.
            int[] scrAddr = spectrum.getScrAddr();
            int[] scr2attr = spectrum.getScr2attr();

            StringBuilder lines = new StringBuilder("[");
            for (int row = 0; row < 24; row++) {
                if (row > 0) lines.append(",");
                lines.append("[");
                for (int col = 0; col < 32; col++) {
                    if (col > 0) lines.append(",");

                    // scrAddr is indexed by scan line (0-191), not character row (0-23).
                    // Each character row has 8 scan lines, so row N starts at scrAddr[N << 3].
                    // This matches how InPort() uses scrAddr[row] where row is a scan line index.
                    int charAddr = scrAddr[row << 3] + col;
                    // scr2attr maps a screen byte address to its attribute byte address
                    int attrAddr = scr2attr[charAddr & 0x1fff];

                    // Screen addresses are offsets into the currently selected screen page.
                    byte ch = spectrum.getMemory().readScreenByte(charAddr & 0x1fff);
                    byte attr = spectrum.getMemory().readScreenByte(attrAddr);

                    int ink = (attr & 0x07) | ((attr & 0x40) != 0 ? 0x08 : 0x00);
                    int paper = ((attr >>> 3) & 0x07) | ((attr & 0x40) != 0 ? 0x08 : 0x00);
                    boolean bright = (attr & 0x20) != 0;

                    // Use proper ZX Spectrum character set mapping
                    char c = ZX_CHAR_MAP[ch & 0xFF];
                    if (c < ' ') c = ' ';

                    lines.append("{");
                    lines.append("\"ch\": ");
                    appendJsonString(lines, c);
                    lines.append(",");
                    lines.append("\"ink\": ").append(ink).append(",");
                    lines.append("\"paper\": ").append(paper).append(",");
                    lines.append("\"bright\": ").append(bright);
                    lines.append("}");
                }
                lines.append("]");
            }
            lines.append("]");
            return "{\"rows\": " + lines + "}";
        }
    }

    /** Appends one correctly escaped JSON string value to the supplied output buffer. */
    private static void appendJsonString(StringBuilder output, char value) {
        output.append('"');
        switch (value) {
            case '"' -> output.append("\\\"");
            case '\\' -> output.append("\\\\");
            case '\b' -> output.append("\\b");
            case '\f' -> output.append("\\f");
            case '\n' -> output.append("\\n");
            case '\r' -> output.append("\\r");
            case '\t' -> output.append("\\t");
            default -> {
                if (value < 0x20) {
                    output.append(String.format("\\u%04x", (int) value));
                } else {
                    output.append(value);
                }
            }
        }
        output.append('"');
    }

    /**
     * Captures the current screen as a base64-encoded PNG image.
     * Creates a new BufferedImage to avoid corrupting the shared tvImage.
     *
     * @return JSON string with base64-encoded PNG data
     */
    public String getScreenImage() {
        synchronized (spectrum) {
            try {
                BufferedImage tvImage = spectrum.getTvImage();
                if (tvImage == null) {
                    return "{\"success\": false,\"error\": \"Screen image not available\"}";
                }

                // Create a COPY of the current screen image to avoid corrupting tvImage
                // The tvImage is shared with the rendering pipeline
                BufferedImage capture = new BufferedImage(
                        tvImage.getWidth(), tvImage.getHeight(), BufferedImage.TYPE_INT_RGB);
                java.awt.Graphics2D gc = capture.createGraphics();
                gc.drawImage(tvImage, 0, 0, null);

                // Also draw the in-progress image (border) if available
                BufferedImage inProgress = spectrum.getInProgressImage();
                if (inProgress != null) {
                    gc.drawImage(inProgress, 0, 0, null);
                }
                gc.dispose();

                ByteArrayOutputStream baos = new ByteArrayOutputStream();
                ImageIO.write(capture, "png", baos);
                String base64 = Base64.getEncoder().encodeToString(baos.toByteArray());
                return String.format("{\"success\": true,\"format\": \"png\",\"width\": %d,\"height\": %d,\"data\": \"%s\"}",
                        capture.getWidth(), capture.getHeight(), base64);
            } catch (IOException e) {
                log.error("Failed to capture screen image", e);
                return "{\"success\": false,\"error\": \"Failed to encode screen image\"}";
            }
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
        if (rangeLength < 1 || rangeLength > 8192 || start + rangeLength > 0x10000) {
            return "{\"success\": false,\"error\": \"memory range must be within 0x0000-0xFFFF and at most 8192 bytes\"}";
        }

        synchronized (spectrum) {
            spectrum.startMemoryReadTrace(start, rangeLength);
        }
        String frameResult = "NONE".equalsIgnoreCase(keyName)
                ? advanceFrames(frameCount)
                : pressKey(keyName, frameCount);
        List<Spectrum.MemoryReadTraceEntry> reads;
        synchronized (spectrum) {
            reads = spectrum.stopMemoryReadTrace();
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
                .append(String.format(",\"range\": \"0x%04X-0x%04X\",\"memory_reads\": %d,\"top_program_counters\": [",
                        start,
                        start + rangeLength - 1,
                        reads.size()));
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

    // =========================================================================
    // Helpers
    // =========================================================================

    /**
     * Parses an address string, supporting both decimal and hex (0x prefix).
     */
    /** Parses a decimal or {@code 0x}-prefixed hexadecimal address. */
    private static int parseAddress(String addr) {
        if (addr.toLowerCase().startsWith("0x")) {
            return Integer.parseInt(addr.substring(2), 16);
        }
        return Integer.parseInt(addr);
    }
}
