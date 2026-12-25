package service;

import java.awt.image.BufferedImage;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

import machine.Memory;
import machine.Spectrum;
import org.springframework.beans.factory.ObjectProvider;
import service.dto.CpuStateView;
import service.dto.EmulatorStatusView;
import service.dto.MemoryDump;
import service.dto.MemoryWriteResult;
import service.dto.ScreenCell;
import snapshots.Z80State;
import utilities.Tape;

/**
 * Read-only emulator state and raw memory access shared by the GUI and the MCP tools.
 *
 * <p>CPU state, status and memory reads are pure observations taken under the emulator lock. Memory
 * writes mutate the machine and invalidate the display when screen bytes change, matching the MCP
 * behaviour of marking the screen dirty only when a visible byte actually differs.
 */
public class EmulatorStateService {

    private final SpectrumAccess spectrumAccess;

    /** Creates the service bound to the lazily-resolved emulator. */
    public EmulatorStateService(ObjectProvider<Spectrum> spectrumProvider) {
        this.spectrumAccess = new SpectrumAccess(spectrumProvider);
    }

    private EmulatorStateService(Spectrum fixedSpectrum) {
        this.spectrumAccess = new SpectrumAccess(fixedSpectrum);
    }

    /**
     * Creates a service bound to a fixed emulator instance, for callers that hold the
     * {@code Spectrum} directly instead of resolving it from the application context.
     */
    public static EmulatorStateService forSpectrum(Spectrum spectrum) {
        Objects.requireNonNull(spectrum, "spectrum");
        return new EmulatorStateService(spectrum);
    }

    /**
     * Captures the current Z80 register state and the active hardware model.
     *
     * @return an immutable CPU state view
     */
    public CpuStateView getCpuState() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            Z80State state = spectrum.getZ80().getZ80State();
            return new CpuStateView(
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
                    state.isIFF1(),
                    state.isIFF2(),
                    state.isHalted(),
                    state.getIM(),
                    spectrum.getSpectrumModel());
        }
    }

    /**
     * Reads a block of memory.
     *
     * @param address start address, {@code 0x0000..0xFFFF}
     * @param length  number of bytes to read, {@code 1..256}, not crossing the address space end
     * @return the captured bytes
     * @throws IllegalArgumentException when the range is outside the Spectrum address space
     */
    public MemoryDump readMemory(int address, int length) {
        requireReadableRange(address, length);
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            Memory memory = spectrum.getMemory();
            byte[] data = new byte[length];
            for (int i = 0; i < length; i++) {
                data[i] = memory.readByte(address + i);
            }
            return new MemoryDump(address, data);
        }
    }

    /**
     * Writes a block of memory, rejecting any read-only target and invalidating the screen when a
     * visible byte changes.
     *
     * @param address start address, {@code 0x0000..0xFFFF}
     * @param data    bytes to write, non-empty and not crossing the address space end
     * @return the typed write outcome
     * @throws IllegalArgumentException when the range or data is invalid
     */
    public MemoryWriteResult writeMemory(int address, byte[] data) {
        Objects.requireNonNull(data, "data");
        if (address < 0 || address > 0xffff || data.length == 0 || data.length > 0x10000 - address) {
            throw new IllegalArgumentException(
                    "Memory range must be within 0x0000-0xFFFF and nonempty");
        }
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            Memory memory = spectrum.getMemory();
            for (int i = 0; i < data.length; i++) {
                if (!memory.isWritable(address + i)) {
                    return MemoryWriteResult.fail(address,
                            String.format("memory at 0x%04X is not writable", address + i));
                }
            }
            boolean screenModified = false;
            for (int i = 0; i < data.length; i++) {
                screenModified |= memory.isScreenByteModified(address + i, data[i]);
                memory.writeByte(address + i, data[i]);
            }
            if (screenModified) {
                spectrum.invalidateScreen(false);
            }
            return MemoryWriteResult.ok(address, data.length);
        }
    }

    /**
     * Captures the high-level emulator status: run state, model, tape deck state and clock position.
     *
     * @return an immutable status view
     */
    public EmulatorStatusView getStatus() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            Tape tape = spectrum.getTape();
            return new EmulatorStatusView(
                    spectrum.isPaused(),
                    spectrum.getSpectrumModel(),
                    tape.isTapePlaying(),
                    tape.isTapeReady(),
                    tape.getSelectedBlock(),
                    tape.getBlockCount(),
                    tape.isAtEnd(),
                    spectrum.getClock().getFrames());
        }
    }

    /**
     * Decodes the 24x32 character grid from screen memory, resolving each glyph through the active
     * character set and UDG table and decoding each attribute cell into ink/paper/bright.
     *
     * <p>Uses the machine's {@code scrAddr} table so the address math is correct on every model, and
     * {@code readScreenByte} so bank switching is honoured on 128K machines.
     *
     * @return 24 rows of 32 decoded cells, in screen order
     */
    public List<List<ScreenCell>> captureScreenCells() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            Memory memory = spectrum.getMemory();
            int[] scrAddr = spectrum.getScrAddr();
            int[] scr2attr = spectrum.getScr2attr();
            Map<Long, Character> glyphs = readScreenGlyphs(memory);

            List<List<ScreenCell>> rows = new ArrayList<>(24);
            for (int row = 0; row < 24; row++) {
                List<ScreenCell> cells = new ArrayList<>(32);
                for (int col = 0; col < 32; col++) {
                    long glyph = 0;
                    for (int scanLine = 0; scanLine < 8; scanLine++) {
                        int address = scrAddr[(row << 3) + scanLine] + col;
                        glyph = (glyph << 8) | (memory.readScreenByte(address & 0x1fff) & 0xffL);
                    }
                    char character = glyphs.getOrDefault(glyph, '?');

                    int charAddress = scrAddr[row << 3] + col;
                    int attrAddress = scr2attr[charAddress & 0x1fff];
                    int attr = memory.readScreenByte(attrAddress) & 0xff;
                    boolean bright = (attr & 0x40) != 0;
                    int ink = (attr & 0x07) | (bright ? 0x08 : 0x00);
                    int paper = ((attr >>> 3) & 0x07) | (bright ? 0x08 : 0x00);
                    cells.add(new ScreenCell(character, ink, paper, bright));
                }
                rows.add(cells);
            }
            return rows;
        }
    }

    /**
     * Decodes the 24x32 character grid from screen memory as plain text lines.
     *
     * <p>Unlike {@link #captureScreenCells()} this never reads attribute memory, matching the
     * compact text output of the MCP screen tool.
     *
     * @return 24 text lines of 32 characters each, in screen order
     */
    public List<String> captureScreenText() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            Memory memory = spectrum.getMemory();
            int[] scrAddr = spectrum.getScrAddr();
            Map<Long, Character> glyphs = readScreenGlyphs(memory);

            List<String> lines = new ArrayList<>(24);
            for (int row = 0; row < 24; row++) {
                StringBuilder text = new StringBuilder(32);
                for (int col = 0; col < 32; col++) {
                    long glyph = 0;
                    for (int scanLine = 0; scanLine < 8; scanLine++) {
                        int address = scrAddr[(row << 3) + scanLine] + col;
                        glyph = (glyph << 8) | (memory.readScreenByte(address & 0x1fff) & 0xffL);
                    }
                    text.append(glyphs.getOrDefault(glyph, '?'));
                }
                lines.add(text.toString());
            }
            return lines;
        }
    }

    /**
     * Renders the current screen memory into a temporary image without disturbing the active
     * display pipeline.
     *
     * @param borderMode border size selector ({@code 0}..{@code 3})
     * @return the rendered image, or {@code null} when no screen capture is available
     */
    public BufferedImage captureScreenImage(int borderMode) {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            return spectrum.captureScreenMemory(borderMode);
        }
    }

    /** System variable holding the base address of the active character set. */
    private static final int CHARS_VARIABLE = 0x5C36;

    /** System variable holding the base address of the user-defined graphics table. */
    private static final int UDG_VARIABLE = 0x5C7B;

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

    private static void requireReadableRange(int address, int length) {
        if (address < 0 || address > 0xffff || length < 1 || length > 256 || length > 0x10000 - address) {
            throw new IllegalArgumentException(
                    "Memory range must be within 0x0000-0xFFFF and 1-256 bytes");
        }
    }
}
