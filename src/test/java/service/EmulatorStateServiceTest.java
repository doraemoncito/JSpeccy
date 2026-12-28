package service;

import java.awt.image.BufferedImage;
import java.util.List;

import machine.MachineTypes;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import service.dto.CpuStateView;
import service.dto.EmulatorStatusView;
import service.dto.MemoryDump;
import service.dto.MemoryWriteResult;
import service.dto.ScreenCell;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

class EmulatorStateServiceTest extends AbstractServiceTest {

    private EmulatorStateService createService() {
        return new EmulatorStateService(spectrumProvider);
    }

    @Test
    @DisplayName("CPU state reflects core registers")
    void cpuStateReflectsCoreRegisters() {
        EmulatorStateService service = createService();
        spectrum.getZ80().setRegPC(0x8000);
        spectrum.getZ80().setRegSP(0xC000);

        CpuStateView state = service.getCpuState();

        assertEquals(0x8000, state.pc());
        assertEquals(0xC000, state.sp());
        assertEquals(MachineTypes.SPECTRUM48K, state.model());
    }

    @Test
    @DisplayName("Reads memory block")
    void readsMemoryBlock() {
        EmulatorStateService service = createService();

        MemoryDump dump = service.readMemory(0x8000, 16);

        assertEquals(0x8000, dump.address());
        assertEquals(16, dump.data().length);
        assertEquals(32, dump.hex().length());
        for (int i = 0; i < dump.data().length; i++) {
            assertEquals(spectrum.getMemory().readByte(0x8000 + i), dump.data()[i]);
        }
    }

    @Test
    @DisplayName("Write then read round trips")
    void writeThenReadRoundTrips() {
        EmulatorStateService service = createService();
        byte[] data = {1, 2, 3, 4};

        MemoryWriteResult written = service.writeMemory(0x9000, data);

        assertTrue(written.success(), written.error());
        assertEquals(0x9000, written.address());
        assertEquals(data.length, written.bytesWritten());
        assertArrayEquals(data, service.readMemory(0x9000, data.length).data());
    }

    @Test
    @DisplayName("Rejects write to read only memory")
    void rejectsWriteToReadOnlyMemory() {
        EmulatorStateService service = createService();

        MemoryWriteResult result = service.writeMemory(0x0000, new byte[]{1});

        assertFalse(result.success());
        assertEquals(0, result.bytesWritten());
        assertTrue(result.error().contains("not writable"), result.error());
    }

    @Test
    @DisplayName("Validates memory ranges")
    void validatesMemoryRanges() {
        EmulatorStateService service = createService();

        assertThrows(IllegalArgumentException.class, () -> service.readMemory(0x0000, 0));
        assertThrows(IllegalArgumentException.class, () -> service.readMemory(0x0000, 257));
        assertThrows(IllegalArgumentException.class, () -> service.readMemory(0xFFFF, 2));
        assertThrows(IllegalArgumentException.class, () -> service.readMemory(-1, 1));
        assertThrows(IllegalArgumentException.class, () -> service.writeMemory(0xFFF0, new byte[32]));
        assertThrows(IllegalArgumentException.class, () -> service.writeMemory(0x8000, new byte[0]));
    }

    @Test
    @DisplayName("Status reports idle machine")
    void statusReportsIdleMachine() {
        EmulatorStateService service = createService();

        EmulatorStatusView status = service.getStatus();

        assertTrue(status.paused());
        assertEquals(MachineTypes.SPECTRUM48K, status.model());
        assertFalse(status.tapeReady());
        assertFalse(status.tapePlaying());
    }

    @Test
    @DisplayName("Capture screen cells decodes glyph and attribute")
    void captureScreenCellsDecodesGlyphAndAttribute() {
        EmulatorStateService service = createService();
        installTestCharacterFont();
        // Attribute 0x47 has bright + ink 7 + paper 0.
        writeScreenCell(0, 0, 0x20, 0x47);
        writeScreenCell(0, 1, 0x41, 0x00);

        List<List<ScreenCell>> rows = service.captureScreenCells();

        assertEquals(24, rows.size());
        assertEquals(32, rows.get(0).size());
        ScreenCell space = rows.get(0).get(0);
        assertEquals(' ', space.character());
        assertEquals(0x0F, space.ink());
        assertEquals(0x08, space.paper());
        assertTrue(space.bright());
        ScreenCell letterA = rows.get(0).get(1);
        assertEquals('A', letterA.character());
        assertEquals(0x00, letterA.ink());
        assertEquals(0x00, letterA.paper());
        assertFalse(letterA.bright());
    }

    @Test
    @DisplayName("Capture screen text returns full grid of decoded characters")
    void captureScreenTextReturnsFullGridOfDecodedCharacters() {
        EmulatorStateService service = createService();
        installTestCharacterFont();
        writeScreenCell(1, 5, 0x41, 0x47);

        List<String> lines = service.captureScreenText();

        assertEquals(24, lines.size());
        for (String line : lines) {
            assertEquals(32, line.length());
        }
        assertEquals('A', lines.get(1).charAt(5));
    }

    @Test
    @DisplayName("Capture screen image renders every border mode")
    void captureScreenImageRendersEveryBorderMode() {
        EmulatorStateService service = createService();

        BufferedImage noBorder = service.captureScreenImage(0);
        BufferedImage standard = service.captureScreenImage(1);
        BufferedImage full = service.captureScreenImage(2);
        BufferedImage huge = service.captureScreenImage(3);

        assertNotNull(noBorder);
        assertNotNull(standard);
        assertNotNull(full);
        assertNotNull(huge);
        // Border widths grow 0 -> 32 -> 48 -> 64 pixels per side.
        assertTrue(noBorder.getWidth() < standard.getWidth());
        assertTrue(standard.getWidth() < full.getWidth());
        assertTrue(full.getWidth() < huge.getWidth());
        assertTrue(noBorder.getHeight() < standard.getHeight());
    }

    // The headless fixture does not initialize the ROM system variables, so the real character
    // set cannot be relied upon. These helpers install a deterministic font in writable RAM and
    // point CHARS_VARIABLE/UDG_VARIABLE at it: character code C is stored as eight bytes all
    // equal to C, so its glyph is C repeated eight times and decodes back to (char) C.

    /** Base address of the controlled character set and user-graphics tables. */
    private static final int TEST_FONT_BASE = 0x8000;

    /** Base address of the controlled UDG table (all-zero glyphs map to nothing useful). */
    private static final int TEST_UDG_BASE = 0x8800;

    /** System variable holding the base address of the active character set. */
    private static final int CHARS_VARIABLE = 0x5C36;

    /** System variable holding the base address of the user-defined graphics table. */
    private static final int UDG_VARIABLE = 0x5C7B;

    /** Installs the deterministic character font and repoints the CHARS/UDG system variables. */
    private void installTestCharacterFont() {
        for (int code = 0x20; code <= 0x7f; code++) {
            for (int row = 0; row < 8; row++) {
                spectrum.getMemory().writeByte(TEST_FONT_BASE + code * 8 + row, (byte) code);
            }
        }
        // Zero the UDG window so its glyphs cannot collide with the character font.
        for (int address = TEST_UDG_BASE; address < TEST_UDG_BASE + 0xa5 * 8 - 0x90 * 8; address++) {
            spectrum.getMemory().writeByte(address, (byte) 0);
        }
        writeWord(CHARS_VARIABLE, TEST_FONT_BASE);
        writeWord(UDG_VARIABLE, TEST_UDG_BASE);
    }

    /** Writes a screen cell whose glyph is {@code charCode} repeated eight times, plus its attribute. */
    private void writeScreenCell(int row, int col, int charCode, int attribute) {
        int[] scrAddr = spectrum.getScrAddr();
        for (int scanLine = 0; scanLine < 8; scanLine++) {
            spectrum.getMemory().writeByte(scrAddr[(row << 3) + scanLine] + col, (byte) charCode);
        }
        // scr2attr holds the attribute offset within the screen page (0x1800+); readScreenByte
        // indexes Ram[screenPage] with it directly, so the writable alias is the full 0x5800+ address.
        int charAddress = scrAddr[row << 3] + col;
        int attrOffset = spectrum.getScr2attr()[charAddress & 0x1fff];
        spectrum.getMemory().writeByte(attrOffset + 0x4000, (byte) attribute);
    }

    private void writeWord(int address, int value) {
        spectrum.getMemory().writeByte(address, (byte) (value & 0xff));
        spectrum.getMemory().writeByte(address + 1, (byte) ((value >>> 8) & 0xff));
    }
}