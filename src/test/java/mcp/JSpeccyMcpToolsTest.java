package mcp;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import configuration.JSpeccySettings;
import configuration.ObjectFactory;
import machine.Keyboard;
import machine.MachineTypes;
import machine.Memory;
import machine.Spectrum;
import machine.SpectrumClock;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Test;
import org.mockito.Mockito;
import snapshots.SpectrumState;
import snapshots.Z80State;
import utilities.Tape;
import z80core.Z80;
import z80core.Z80.IntMode;

import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.IOException;
import java.util.Base64;
import java.time.Duration;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicLong;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Unit tests for {@link JSpeccyMcpTools}.
 * Uses a mocked {@link Spectrum} instance to test tool logic without full emulation.
 */
class JSpeccyMcpToolsTest {

    private Spectrum mockSpectrum;
    private Z80 mockZ80;
    private Z80State mockZ80State;
    private Memory mockMemory;
    private Tape mockTape;
    private SpectrumClock mockClock;
    private JSpeccySettings settings;
    private JSpeccyMcpTools tools;

    @BeforeEach
    void setUp() throws Exception {
        // Mock Spectrum and its subsystems
        mockSpectrum = Mockito.mock(Spectrum.class);
        mockZ80 = Mockito.mock(Z80.class);
        mockZ80State = Mockito.mock(Z80State.class);
        mockMemory = Mockito.mock(Memory.class);
        mockTape = Mockito.mock(Tape.class);
        mockClock = Mockito.mock(SpectrumClock.class);

        // Wire up the mocks
        when(mockSpectrum.getZ80()).thenReturn(mockZ80);
        when(mockZ80.getZ80State()).thenReturn(mockZ80State);
        when(mockSpectrum.getMemory()).thenReturn(mockMemory);
        when(mockMemory.isWritable(anyInt())).thenReturn(true);
        when(mockMemory.captureWritableRange(anyInt(), anyInt())).thenReturn(mock(Memory.WritableRange.class));
        when(mockSpectrum.getTape()).thenReturn(mockTape);
        when(mockSpectrum.getClock()).thenReturn(mockClock);
        when(mockSpectrum.isPaused()).thenReturn(true);
        when(mockSpectrum.getSpectrumModel()).thenReturn(MachineTypes.SPECTRUM48K);
        when(mockSpectrum.getSpectrumState()).thenReturn(Mockito.mock(SpectrumState.class));

        // Screen accessors — use the Spectrum's interleaved bitmap scanline layout.
        int[] scrAddr = new int[192];
        for (int row = 0; row < 24; row++) {
            int base = ((row & 0x18) << 8) + ((row & 0x07) << 5);
            for (int scan = 0; scan < 8; scan++) {
                scrAddr[row * 8 + scan] = 0x4000 + base + scan * 256;
            }
        }
        // scr2attr maps screen-page offsets to attribute offsets, like Spectrum's screen table.
        int[] scr2attr = new int[6144];
        for (int i = 0; i < 0x1800; i++) {
            int address = 0x4000 + i;
            int row = ((address & 0xe0) >>> 5) | ((address & 0x1800) >>> 8);
            int col = address & 0x1f;
            scr2attr[i] = 0x1800 + row * 32 + col;
        }
        when(mockSpectrum.getScrAddr()).thenReturn(scrAddr);
        when(mockSpectrum.getScr2attr()).thenReturn(scr2attr);

        // Settings from ObjectFactory
        ObjectFactory factory = new ObjectFactory();
        settings = factory.createJSpeccySettings();

        tools = new JSpeccyMcpTools(mockSpectrum, settings);
    }

    // =========================================================================
    // CPU State Tests
    // =========================================================================

    @Nested
    @DisplayName("CPU State")
    class CpuStateTests {

        @Test
        @DisplayName("getCpuState returns JSON with all register values")
        void getCpuState_returnsJsonWithRegisters() {
            // Set up Z80 state
            when(mockZ80State.getRegPC()).thenReturn(0x4100);
            when(mockZ80State.getRegSP()).thenReturn(0x5C00);
            when(mockZ80State.getRegH()).thenReturn(0x12);
            when(mockZ80State.getRegL()).thenReturn(0x34);
            when(mockZ80State.getRegD()).thenReturn(0x56);
            when(mockZ80State.getRegE()).thenReturn(0x78);
            when(mockZ80State.getRegB()).thenReturn(0x9A);
            when(mockZ80State.getRegC()).thenReturn(0xBC);
            when(mockZ80State.getRegA()).thenReturn(0xDE);
            when(mockZ80State.getRegF()).thenReturn(0x01);
            when(mockZ80State.getRegIX()).thenReturn(0x8000);
            when(mockZ80State.getRegIY()).thenReturn(0x9000);
            when(mockZ80State.getRegI()).thenReturn(0x10);
            when(mockZ80State.getRegR()).thenReturn(0x20);
            when(mockZ80State.isIFF1()).thenReturn(true);
            when(mockZ80State.isIFF2()).thenReturn(false);
            when(mockZ80State.isHalted()).thenReturn(false);
            when(mockZ80State.getIM()).thenReturn(IntMode.IM0);

            String result = tools.getCpuState();

            assertNotNull(result);
            assertTrue(result.contains("\"pc\": \"0x4100\""));
            assertTrue(result.contains("\"sp\": \"0x5C00\""));
            assertTrue(result.contains("\"hl\": \"0x1234\""));
            assertTrue(result.contains("\"de\": \"0x5678\""));
            assertTrue(result.contains("\"bc\": \"0x9ABC\""));
            assertTrue(result.contains("\"af\": \"0xDE01\""));
            assertTrue(result.contains("\"ix\": \"0x8000\""));
            assertTrue(result.contains("\"iy\": \"0x9000\""));
            assertTrue(result.contains("\"i\": \"0x10\""));
            assertTrue(result.contains("\"r\": \"0x20\""));
            assertTrue(result.contains("\"iff1\": true"));
            assertTrue(result.contains("\"iff2\": false"));
            assertTrue(result.contains("\"halted\": false"));
            assertTrue(result.contains("\"im\": 0"));
            assertTrue(result.contains("\"model\": \"SPECTRUM48K\""));
        }

        @Test
        @DisplayName("getCpuState returns flags as binary string")
        void getCpuState_flagsFormattedCorrectly() {
            // Flags: S=1, Z=0, 5=0, H=0, 3=0, P=0, N=0, C=1 -> "10000001" = 0x81
            when(mockZ80State.getRegF()).thenReturn(0x81);
            when(mockZ80State.getRegPC()).thenReturn(0);
            when(mockZ80State.getRegSP()).thenReturn(0);
            when(mockZ80State.getRegH()).thenReturn(0);
            when(mockZ80State.getRegL()).thenReturn(0);
            when(mockZ80State.getRegD()).thenReturn(0);
            when(mockZ80State.getRegE()).thenReturn(0);
            when(mockZ80State.getRegB()).thenReturn(0);
            when(mockZ80State.getRegC()).thenReturn(0);
            when(mockZ80State.getRegA()).thenReturn(0);
            when(mockZ80State.getRegIX()).thenReturn(0);
            when(mockZ80State.getRegIY()).thenReturn(0);
            when(mockZ80State.getRegI()).thenReturn(0);
            when(mockZ80State.getRegR()).thenReturn(0);
            when(mockZ80State.isIFF1()).thenReturn(false);
            when(mockZ80State.isIFF2()).thenReturn(false);
            when(mockZ80State.isHalted()).thenReturn(false);
            when(mockZ80State.getIM()).thenReturn(IntMode.IM0);

            String result = tools.getCpuState();

            assertTrue(result.contains("\"flags\": \"10000001\""));
        }

        @Test
        @DisplayName("invokeSubroutine runs to its return sentinel and restores CPU state")
        void invokeSubroutine_runsBoundedRoutine() {
            when(mockSpectrum.stopMemoryReadTrace()).thenReturn(java.util.List.of(
                    new Spectrum.MemoryReadTraceEntry(0xa902, 0x4000)));
            when(mockSpectrum.stopMemoryWriteTrace()).thenReturn(java.util.List.of(
                    new Spectrum.MemoryWriteTraceEntry(0xa900, 0x4000, 0x51, 0x4000, 0x4000, 0x0002),
                    new Spectrum.MemoryWriteTraceEntry(0xa900, 0x4001, 0x52, 0x4001, 0x4001, 0x0001),
                    new Spectrum.MemoryWriteTraceEntry(0xa7fc, 0x5800, 0x53, 0x5800, 0x5800, 0x0000)));
            Z80State savedState = new Z80State();
            savedState.setRegSP(0x7000);
            savedState.setRegPC(0x1234);
            Z80State callState = new Z80State();
            callState.setRegSP(0x7000);
            when(mockZ80.getZ80State()).thenReturn(savedState, callState);
            when(mockZ80.getRegPC()).thenReturn(0x9000, 0xffff);
            when(mockZ80.getLastReturnStackPointer()).thenReturn(0x7002);

            String result = tools.invokeSubroutine(
                    "0x9000", "", "", "", "", "", "", "0x7002", "0x1234,0x5678", "10", "", "");

            assertTrue(result.contains("\"success\": true"));
            assertTrue(result.contains("\"returned\": true"));
            assertTrue(result.contains("\"instructions\": 1"));
            assertTrue(result.contains("\"memory_reads\": 1"));
            assertTrue(result.contains("\"memory_writes\": 3"));
            assertTrue(result.contains("\"trace_start\": \"0x4000\""));
            assertTrue(result.contains("\"trace_length\": 6912"));
            assertTrue(result.contains("\"pc\": \"0xA900\""));
            verify(mockZ80).execute(1);
            verify(mockZ80).setZ80State(savedState);
            verify(mockClock).restore(0, 0);
            verify(mockClock).restore(0, 0, 0);
            verify(mockSpectrum).startMemoryWriteTrace(0x4000, 0x1b00);
            verify(mockSpectrum).startMemoryReadTrace(0x4000, 0x1b00);
            verify(mockSpectrum).stopMemoryReadTrace();
            verify(mockSpectrum).stopMemoryWriteTrace();
            verify(mockMemory).writeByte(0x7004, (byte) 0x34);
            verify(mockMemory).writeByte(0x7005, (byte) 0x12);
        }

        @Test
        @DisplayName("invokeSubroutine reports success false when the instruction budget is exhausted")
        void invokeSubroutine_budgetExhaustedReportsNotReturned() {
            when(mockSpectrum.stopMemoryReadTrace()).thenReturn(java.util.List.of());
            when(mockSpectrum.stopMemoryWriteTrace()).thenReturn(java.util.List.of());
            Z80State savedState = new Z80State();
            savedState.setRegSP(0x7000);
            when(mockZ80.getZ80State()).thenReturn(savedState);
            // The routine never reaches the RET sentinel: PC stays inside the routine, so the
            // decoder loop exhausts the instruction budget instead.
            when(mockZ80.getRegPC()).thenReturn(0x9000);

            String result = tools.invokeSubroutine(
                    "0x9000", "", "", "", "", "", "", "0x7002", "", "3", "", "");

            assertTrue(result.contains("\"success\": false,\"returned\": false"));
            assertTrue(result.contains("\"instructions\": 3"));
            assertTrue(result.contains("\"frames\": 0"));
            verify(mockZ80, times(3)).execute(anyInt());
        }

        @Test
        @DisplayName("invokeSubroutine traces a caller-selected memory range")
        void invokeSubroutine_tracesCustomMemoryRange() {
            when(mockSpectrum.stopMemoryReadTrace()).thenReturn(java.util.List.of(
                    new Spectrum.MemoryReadTraceEntry(0xa902, 0x9600)));
            when(mockSpectrum.stopMemoryWriteTrace()).thenReturn(java.util.List.of(
                    new Spectrum.MemoryWriteTraceEntry(0xa900, 0x9600, 0x51, 0x9600, 0x9600, 0x0001)));
            Z80State savedState = new Z80State();
            savedState.setRegSP(0x7000);
            Z80State callState = new Z80State();
            callState.setRegSP(0x7000);
            when(mockZ80.getZ80State()).thenReturn(savedState, callState);
            when(mockZ80.getRegPC()).thenReturn(0x9000, 0xffff);
            when(mockZ80.getLastReturnStackPointer()).thenReturn(0x7000);

            String result = tools.invokeSubroutine(
                    "0x9000", "", "", "", "", "", "", "", "", "10", "0x9600", "512");

            assertTrue(result.contains("\"memory_writes\": 1"));
            assertTrue(result.contains("\"memory_reads\": 1"));
            assertTrue(result.contains("\"trace_start\": \"0x9600\""));
            assertTrue(result.contains("\"trace_length\": 512"));
            verify(mockSpectrum).startMemoryWriteTrace(0x9600, 512);
            verify(mockSpectrum).startMemoryReadTrace(0x9600, 512);
        }
    }

    // =========================================================================
    // Memory Tests
    // =========================================================================

    @Nested
    @DisplayName("Memory Operations")
    class MemoryTests {

        @Test
        @DisplayName("readMemory returns hex dump of memory bytes")
        void readMemory_returnsHexDump() {
            // Mock reading 3 bytes: 0xDE, 0xAD, 0xBE
            when(mockMemory.readByte(0x5000)).thenReturn((byte) 0xDE);
            when(mockMemory.readByte(0x5001)).thenReturn((byte) 0xAD);
            when(mockMemory.readByte(0x5002)).thenReturn((byte) 0xBE);

            String result = tools.readMemory("0x5000", "3");

            assertTrue(result.contains("\"address\": \"0x5000\""));
            assertTrue(result.contains("\"length\": 3"));
            assertTrue(result.contains("\"data\": \"deadbe\""));
        }

        @Test
        @DisplayName("readMemory with decimal address")
        void readMemory_decimalAddress() {
            when(mockMemory.readByte(20480)).thenReturn((byte) 0x41);

            String result = tools.readMemory("20480", "1");

            assertTrue(result.contains("\"address\": \"0x5000\""));
            assertTrue(result.contains("\"data\": \"41\""));
        }

        @Test
        @DisplayName("writeMemory writes bytes and returns count")
        void writeMemory_writesBytes() {
            String result = tools.writeMemory("0x5000", "DEADBEEF");

            verify(mockMemory).writeByte(0x5000, (byte) 0xDE);
            verify(mockMemory).writeByte(0x5001, (byte) 0xAD);
            verify(mockMemory).writeByte(0x5002, (byte) 0xBE);
            verify(mockMemory).writeByte(0x5003, (byte) 0xEF);

            assertTrue(result.contains("\"address\": \"0x5000\""));
            assertTrue(result.contains("\"bytes_written\": 4"));
        }

        @Test
        @DisplayName("writeMemory with decimal address")
        void writeMemory_decimalAddress() {
            tools.writeMemory("20480", "41");

            verify(mockMemory).writeByte(20480, (byte) 0x41);
        }

        @Test
        @DisplayName("Rejects out of range memory access without touching memory")
        void rejectsOutOfRangeMemoryAccessWithoutTouchingMemory() {
            assertTrue(tools.readMemory("0xffff", "2").contains("\"success\": false"));
            assertTrue(tools.readMemory("-1", "1").contains("\"success\": false"));
            assertTrue(tools.readMemory("0x4000", "257").contains("\"success\": false"));
            assertTrue(tools.writeMemory("0xffff", "1234").contains("\"success\": false"));
            assertTrue(tools.writeMemory("0x10000", "12").contains("\"success\": false"));
            verifyNoInteractions(mockMemory);
        }
    }

    // =========================================================================
    // Snapshot Tests
    // =========================================================================

    @Nested
    @DisplayName("Snapshot Operations")
    class SnapshotTests {

        @Test
        @DisplayName("loadSnapshot returns error for non-existent file")
        void loadSnapshot_fileNotFound() {
            String result = tools.loadSnapshot("/nonexistent/file.sna");

            assertTrue(result.contains("\"success\": false"));
            assertTrue(result.contains("File not found"));
        }

        @Test
        void loadSnapshotRejectsUnknownModelOverride() {
            String result = tools.loadSnapshot("/missing/game.rzx", "NOT_A_SPECTRUM");

            assertTrue(result.contains("\"success\": false"));
            assertTrue(result.contains("Invalid model"));
        }

        @Test
        void exposesTimeMachineRecordingControls() {
            assertTrue(tools.startTimeMachineRecording().contains("Time Machine recording started"));
            verify(mockSpectrum).startRzxRecording();
            assertTrue(tools.saveTimeMachineRecording("capture.tap").contains(".rzx extension"));
            assertTrue(tools.loadTimeMachineRecording("capture.tap", "").contains(".rzx extension"));
        }

        @Test
        @DisplayName("loadSnapshot handles corrupt snapshot file")
        void loadSnapshot_corruptFile() {
            // Create a corrupt snapshot file (12 zero bytes is not a valid SNA)
            File tempFile = createTempSnapshot();
            try {
                String result = tools.loadSnapshot(tempFile.getAbsolutePath());

                // SnapshotFactory throws SnapshotException for a 12-byte all-zero file
                // The tool catches it and returns {"success": false, "error": "..."}
                assertTrue(result.contains("\"success\": false"), "Should report failure");
                assertTrue(result.contains("\"error\""), "Should contain an error message");
            } finally {
                tempFile.delete();
            }
        }

        @Test
        @DisplayName("saveSnapshot returns error for unknown format")
        void saveSnapshot_unknownFormat() {
            String result = tools.saveSnapshot("/tmp/test.zip");

            assertTrue(result.contains("\"success\": false"));
            assertTrue(result.contains("Unknown format"));
            assertTrue(tools.saveSnapshot("/tmp/test").contains("Unknown format"));
        }

        private File createTempSnapshot() {
            try {
                File f = File.createTempFile("test", ".sna");
                // Write a minimal 12-byte SNA header
                java.io.FileOutputStream fos = new java.io.FileOutputStream(f);
                fos.write(new byte[12]); // Minimal SNA file
                fos.close();
                return f;
            } catch (IOException e) {
                throw new RuntimeException(e);
            }
        }
    }

    // =========================================================================
    // Control Tests
    // =========================================================================

    @Nested
    @DisplayName("Emulator Control")
    class ControlTests {

        @Test
        @DisplayName("setSpectrumKey updates and releases the Spectrum key matrix")
        void setSpectrumKeyUpdatesKeyboardMatrix() {
            Keyboard keyboard = new Keyboard(new ObjectFactory().createKeyboardJoystickType(), null, null);

            keyboard.setSpectrumKey(Keyboard.SpectrumKey.DIG1, true);
            assertEquals(0xfe, keyboard.readKeyboardPort(0xf7ff, false));

            keyboard.setSpectrumKey(Keyboard.SpectrumKey.DIG1, false);
            assertEquals(0xff, keyboard.readKeyboardPort(0xf7ff, false));
        }

        @Test
        @DisplayName("setSpectrumKey maps letters, special keys and cursor keys to the matrix")
        void setSpectrumKey_mapsVariousKeys() {
            Keyboard keyboard = new Keyboard(new ObjectFactory().createKeyboardJoystickType(), null, null);

            // Letter 'A' is row 1, column 0
            keyboard.setSpectrumKey(Keyboard.SpectrumKey.A, true);
            assertEquals(0xfe, keyboard.readKeyboardPort(0xfdff, false));
            keyboard.setSpectrumKey(Keyboard.SpectrumKey.A, false);
            assertEquals(0xff, keyboard.readKeyboardPort(0xfdff, false));

            // SPACE is row 7, column 0
            keyboard.setSpectrumKey(Keyboard.SpectrumKey.SPACE, true);
            assertEquals(0xfe, keyboard.readKeyboardPort(0x7fff, false));
            keyboard.setSpectrumKey(Keyboard.SpectrumKey.SPACE, false);
            assertEquals(0xff, keyboard.readKeyboardPort(0x7fff, false));

            // SYMBOL SHIFT is row 7, column 1
            keyboard.setSpectrumKey(Keyboard.SpectrumKey.SYMBOL_SHIFT, true);
            assertEquals(0xfd, keyboard.readKeyboardPort(0x7fff, false));
            keyboard.setSpectrumKey(Keyboard.SpectrumKey.SYMBOL_SHIFT, false);
            assertEquals(0xff, keyboard.readKeyboardPort(0x7fff, false));

            // CAPS SHIFT is row 0, column 0
            keyboard.setSpectrumKey(Keyboard.SpectrumKey.CAPS_SHIFT, true);
            assertEquals(0xfe, keyboard.readKeyboardPort(0xfeff, false));
            keyboard.setSpectrumKey(Keyboard.SpectrumKey.CAPS_SHIFT, false);
            assertEquals(0xff, keyboard.readKeyboardPort(0xfeff, false));

            // Cursor LEFT = CAPS SHIFT (row 0, bit 0) plus 5 (row 3, bit 4)
            keyboard.setSpectrumKey(Keyboard.SpectrumKey.LEFT, true);
            assertEquals(0xfe, keyboard.readKeyboardPort(0xfeff, false));
            assertEquals(0xef, keyboard.readKeyboardPort(0xf7ff, false));
            keyboard.setSpectrumKey(Keyboard.SpectrumKey.LEFT, false);
            assertEquals(0xff, keyboard.readKeyboardPort(0xfeff, false));
            assertEquals(0xff, keyboard.readKeyboardPort(0xf7ff, false));
        }

        @Test
        @DisplayName("pressKey rejects unsupported keys and frame counts")
        void pressKey_rejectsInvalidInput() {
            assertTrue(tools.pressKey("NOPE", "1").contains("\"success\": false"));
            assertTrue(tools.pressKey("SHIFT++P", "1").contains("\"success\": false"));
            assertTrue(tools.pressKey("RIGHT", "0").contains("\"success\": false"));
            assertTrue(tools.pressKey("RIGHT", String.valueOf(JSpeccyMcpTools.MAX_FRAMES_PER_CALL + 1))
                    .contains("\"success\": false"));
            assertTrue(tools.pressKey("RIGHT", "not-a-number").contains("\"success\": false"));
            verifyNoInteractions(mockSpectrum);
        }

        @Test
        @DisplayName("pressKey advances timed frames and releases the key")
        void pressKey_advancesTimedFramesAndReleasesKey() {
            Keyboard keyboard = mock(Keyboard.class);
            AtomicLong frames = new AtomicLong();
            when(mockClock.getFrames()).thenAnswer(invocation -> frames.getAndIncrement());
            mockRunningState();
            when(mockSpectrum.getKeyboard()).thenReturn(keyboard);
            when(keyboard.readKeyboardPort(0x00ff, false)).thenReturn(0xfe);

            String result = tools.pressKey("RIGHT", "2");

            verify(mockSpectrum).startEmulation();
            verify(mockSpectrum).stopEmulation();
            verify(keyboard).setSpectrumKey(Keyboard.SpectrumKey.RIGHT, true);
            verify(keyboard).setSpectrumKey(Keyboard.SpectrumKey.RIGHT, false);
            assertTrue(result.contains("\"keyboard_port\": \"0xFE\""));
            assertTrue(result.contains("\"success\": true"));
        }

        @Test
        @DisplayName("pressKey presses and releases Spectrum modifier chords")
        void pressKey_supportsModifierChords() {
            Keyboard keyboard = mock(Keyboard.class);
            AtomicLong frames = new AtomicLong();
            when(mockClock.getFrames()).thenAnswer(invocation -> frames.getAndIncrement());
            mockRunningState();
            when(mockSpectrum.getKeyboard()).thenReturn(keyboard);

            String result = tools.pressKey("SHIFT+P", "2");
            String symbolResult = tools.pressKey("SYMBOL+P", "2");

            assertTrue(result.contains("\"success\": true"));
            assertTrue(symbolResult.contains("\"success\": true"));
            verify(keyboard).setSpectrumKey(Keyboard.SpectrumKey.CAPS_SHIFT, true);
            verify(keyboard, times(2)).setSpectrumKey(Keyboard.SpectrumKey.P, true);
            verify(keyboard, times(2)).setSpectrumKey(Keyboard.SpectrumKey.P, false);
            verify(keyboard).setSpectrumKey(Keyboard.SpectrumKey.CAPS_SHIFT, false);
            verify(keyboard).setSpectrumKey(Keyboard.SpectrumKey.SYMBOL_SHIFT, true);
            verify(keyboard).setSpectrumKey(Keyboard.SpectrumKey.SYMBOL_SHIFT, false);
        }

        @Test
        @DisplayName("advanceFrames advances a bounded interval and restores paused state")
        void advanceFrames_advancesFramesAndStops() {
            AtomicLong frames = new AtomicLong();
            when(mockClock.getFrames()).thenAnswer(invocation -> frames.getAndIncrement());
            mockRunningState();

            String result = tools.advanceFrames("3");

            verify(mockSpectrum).startEmulation();
            verify(mockSpectrum).stopEmulation();
            assertTrue(result.contains("\"success\": true"));
        }

        @Test
        @DisplayName("advanceFrames accepts the maximum frame count in a single call")
        void advanceFrames_acceptsMaximumFrameCount() {
            mockRunningState();
            when(mockClock.getFrames()).thenReturn(0L, (long) JSpeccyMcpTools.MAX_FRAMES_PER_CALL);

            String result = tools.advanceFrames(String.valueOf(JSpeccyMcpTools.MAX_FRAMES_PER_CALL));

            verify(mockSpectrum).startEmulation();
            verify(mockSpectrum).stopEmulation();
            assertTrue(result.contains("\"success\": true"));
            assertTrue(result.contains("\"frames\": " + JSpeccyMcpTools.MAX_FRAMES_PER_CALL));
        }

        @Test
        @DisplayName("advanceFrames rejects frame counts outside the supported range")
        void advanceFrames_rejectsFrameCountsOutsideRange() {
            String aboveMaximum = tools.advanceFrames(String.valueOf(JSpeccyMcpTools.MAX_FRAMES_PER_CALL + 1));
            assertTrue(aboveMaximum.contains("\"success\": false"));
            assertTrue(aboveMaximum.contains(String.valueOf(JSpeccyMcpTools.MAX_FRAMES_PER_CALL)));
            assertTrue(tools.advanceFrames("0").contains("\"success\": false"));
            verifyNoInteractions(mockSpectrum);
        }

        @Test
        @DisplayName("Bounded commands return promptly when emulation pauses")
        void boundedCommandsReturnPromptlyWhenEmulationPauses() throws Exception {
            Keyboard keyboard = mock(Keyboard.class);
            when(mockSpectrum.getKeyboard()).thenReturn(keyboard);
            when(mockClock.getFrames()).thenReturn(10L);

            assertTimeoutPreemptively(Duration.ofMillis(500), () -> {
                JsonNode key = new ObjectMapper().readTree(tools.pressKey("V", "100"));
                assertEquals(0, key.path("frames").asInt());
                assertEquals("paused", key.path("stopped").asText());
                JsonNode advance = new ObjectMapper().readTree(tools.advanceFrames("100"));
                assertEquals(0, advance.path("frames").asInt());
                assertEquals("paused", advance.path("stopped").asText());
            });
            verify(keyboard).setSpectrumKey(Keyboard.SpectrumKey.V, false);
        }

        @Test
        @DisplayName("Advance frames handles clock reset during first frame")
        void advanceFramesHandlesClockResetDuringFirstFrame() throws Exception {
            mockRunningState();
            when(mockClock.getFrames()).thenReturn(123L, 1L, 2L, 3L);

            assertTimeoutPreemptively(Duration.ofMillis(500), () -> {
                JsonNode result = new ObjectMapper().readTree(tools.advanceFrames("3"));
                assertTrue(result.path("success").asBoolean());
                assertEquals(3, result.path("frames").asInt());
            });
        }

        private void mockRunningState() {
            AtomicBoolean paused = new AtomicBoolean(true);
            when(mockSpectrum.isPaused()).thenAnswer(invocation -> paused.get());
            doAnswer(invocation -> {
                paused.set(false);
                return null;
            }).when(mockSpectrum).startEmulation();
            doAnswer(invocation -> {
                paused.set(true);
                return null;
            }).when(mockSpectrum).stopEmulation();
        }

        @Test
        @DisplayName("traceScreenWrites summarizes screen-writing instruction addresses")
        void traceScreenWrites_summarizesProgramCounters() throws Exception {
            Keyboard keyboard = mock(Keyboard.class);
            AtomicLong frames = new AtomicLong();
            when(mockClock.getFrames()).thenAnswer(invocation -> frames.getAndIncrement());
            when(mockSpectrum.isPaused()).thenReturn(true);
            when(mockSpectrum.getKeyboard()).thenReturn(keyboard);
            when(mockSpectrum.stopScreenWriteTrace()).thenReturn(java.util.List.of(
                    new Spectrum.ScreenWriteTraceEntry(0xb123, 0x4000, 0x4000, 0xe000, 0x0102),
                    new Spectrum.ScreenWriteTraceEntry(0xb123, 0x4001, 0x4001, 0xe001, 0x0102),
                    new Spectrum.ScreenWriteTraceEntry(0xb456, 0x5800, 0x5800, 0xe100, 0x0202)));
            when(mockSpectrum.getScreenWriteTraceDropped()).thenReturn(7L);

            JsonNode result = new ObjectMapper().readTree(tools.traceScreenWrites("SPACE", "2"));

            assertTrue(result.path("success").asBoolean());
            assertEquals(3, result.path("screen_writes").asInt());
            assertEquals(7, result.path("dropped").asLong());
            assertEquals("0xB123", result.path("top_program_counters").get(0).path("pc").asText());
            assertEquals(2, result.path("top_program_counters").get(0).path("writes").asInt());
            assertEquals("0xE000", result.path("top_program_counters").get(0).path("de").asText());
            verify(mockSpectrum).startScreenWriteTrace();
            verify(mockSpectrum).stopScreenWriteTrace();
        }

        @Test
        @DisplayName("traceMemoryWrites summarizes memory-writing instruction addresses")
        void traceMemoryWrites_summarizesProgramCounters() throws Exception {
            AtomicLong frames = new AtomicLong();
            when(mockClock.getFrames()).thenAnswer(invocation -> frames.getAndIncrement());
            when(mockSpectrum.isPaused()).thenReturn(true);
            when(mockSpectrum.stopMemoryWriteTrace()).thenReturn(java.util.List.of(
                    new Spectrum.MemoryWriteTraceEntry(0xd1ac, 0x9700, 0x51, 0x9700, 0x9700, 0x0010),
                    new Spectrum.MemoryWriteTraceEntry(0xd1ac, 0x9701, 0x52, 0x9701, 0x9701, 0x000f),
                    new Spectrum.MemoryWriteTraceEntry(0xa020, 0x9702, 0x53, 0x9702, 0x9702, 0x000e)));
            when(mockSpectrum.getMemoryWriteTraceDropped()).thenReturn(5L);

            JsonNode result = new ObjectMapper().readTree(tools.traceMemoryWrites("NONE", "2", "0x9700", "16"));

            assertTrue(result.path("success").asBoolean());
            assertEquals(3, result.path("memory_writes").asInt());
            assertEquals(5, result.path("dropped").asLong());
            assertEquals("0xD1AC", result.path("top_program_counters").get(0).path("pc").asText());
            assertEquals("0x51", result.path("top_program_counters").get(0).path("first_value").asText());
            assertEquals("0x9700", result.path("top_program_counters").get(0).path("hl").asText());
            verify(mockSpectrum).startMemoryWriteTrace(0x9700, 16);
            verify(mockSpectrum).stopMemoryWriteTrace();
        }

        @Test
        @DisplayName("startEmulation calls startEmulation on Spectrum")
        void startEmulation_startsEmulation() {
            String result = tools.startEmulation();

            verify(mockSpectrum).startEmulation();
            assertTrue(result.contains("\"success\": true"));
            assertTrue(result.contains("\"paused\": false"));
        }

        @Test
        @DisplayName("pauseEmulation calls stopEmulation on Spectrum")
        void pauseEmulation_stopsEmulation() {
            String result = tools.pauseEmulation();

            verify(mockSpectrum).stopEmulation();
            assertTrue(result.contains("\"success\": true"));
            assertTrue(result.contains("\"paused\": true"));
        }

        @Test
        @DisplayName("reset stops emulation and resets")
        void reset_stopsAndResets() {
            String result = tools.reset();

            verify(mockSpectrum).stopEmulation();
            verify(mockSpectrum).resetImmediately();
            assertTrue(result.contains("\"success\": true"));
            assertTrue(result.contains("reset"));
        }

        @Test
        @DisplayName("step executes one frame via generateFrame")
        void step_executesOneFrame() {
            when(mockClock.getFrames()).thenReturn(42L);

            String result = tools.step();

            verify(mockSpectrum).generateFrame();
            verify(mockSpectrum).drawFrame();
            assertTrue(result.contains("\"success\": true"));
            assertTrue(result.contains("\"frames\": 42"));
        }

        @Test
        @DisplayName("step stops emulation first if running")
        void step_stopsIfRunning() {
            when(mockSpectrum.isPaused()).thenReturn(false);

            tools.step();

            verify(mockSpectrum).stopEmulation();
            verify(mockSpectrum).generateFrame();
            verify(mockSpectrum).drawFrame();
        }

        @Test
        @DisplayName("getStatus returns emulator state")
        void getStatus_returnsState() {
            when(mockTape.isTapePlaying()).thenReturn(false);
            when(mockTape.isTapeReady()).thenReturn(true);
            when(mockClock.getFrames()).thenReturn(100L);

            String result = tools.getStatus();

            assertTrue(result.contains("\"paused\": true"));
            assertTrue(result.contains("\"model\": \"SPECTRUM48K\""));
            assertTrue(result.contains("\"tape_playing\": false"));
            assertTrue(result.contains("\"tape_ready\": true"));
            assertTrue(result.contains("\"frames\": 100"));
        }

        @Test
        @DisplayName("setBreakpoint configures a Spectrum breakpoint")
        void setBreakpoint_setsBreakpoint() {
            String result = tools.setBreakpoint("0x4100");

            verify(mockSpectrum).setMcpBreakpoint(0x4100);
            assertTrue(result.contains("\"success\": true"));
            assertTrue(result.contains("\"address\": \"0x4100\""));
        }

        @Test
        @DisplayName("Breakpoint and trace reject out of range addresses")
        void breakpointAndTraceRejectOutOfRangeAddresses() {
            assertTrue(tools.setBreakpoint("0x10000").contains("\"success\": false"));
            assertTrue(tools.clearBreakpoint("-1").contains("\"success\": false"));
            assertTrue(tools.traceMemoryWrites("NONE", "1", "0x7fffffff", "8")
                    .contains("\"success\": false"));
            verify(mockSpectrum, never()).setMcpBreakpoint(anyInt());
            verify(mockSpectrum, never()).clearMcpBreakpoint(anyInt());
            verify(mockSpectrum, never()).startMemoryWriteTrace(anyInt(), anyInt());
        }

        @Test
        @DisplayName("clearBreakpoint clears the Spectrum breakpoint")
        void clearBreakpoint_clearsBreakpoint() {
            String result = tools.clearBreakpoint("0x4100");

            verify(mockSpectrum).clearMcpBreakpoint(0x4100);
            assertTrue(result.contains("\"success\": true"));
            assertTrue(result.contains("\"address\": \"0x4100\""));
        }

        @Test
        @DisplayName("getBreakpointHit returns captured renderer arguments")
        void getBreakpointHit_returnsRegisters() throws Exception {
            Z80State state = new Z80State();
            state.setRegAF(0xa581);
            state.setRegHL(0x4000);
            state.setRegDE(0xd000);
            state.setRegBC(0x0102);
            state.setRegSP(0x5ff0);
            state.setRegIX(0x9000);
            state.setRegIY(0x7000);
            state.setRegI(0x3f);
            state.setRegR(0x7a);
            state.setRegAFx(0x1122);
            state.setIFF1(true);
            state.setIFF2(true);
            state.setIM(IntMode.IM1);
            when(mockSpectrum.getMcpBreakpointHit()).thenReturn(new Spectrum.DebugBreakpointHit(0xbae5, 0x77, state));

            JsonNode result = new ObjectMapper().readTree(tools.getBreakpointHit());

            assertTrue(result.path("hit").asBoolean());
            assertEquals("0xBAE5", result.path("address").asText());
            assertEquals("0xA581", result.path("af").asText());
            assertEquals("0x4000", result.path("hl").asText());
            assertEquals("0xD000", result.path("de").asText());
            assertEquals("0x7000", result.path("iy").asText());
            assertEquals("0x1122", result.path("af_alt").asText());
            assertTrue(result.path("iff1").asBoolean());
            assertEquals(1, result.path("im").asInt());
        }

        @Test
        @DisplayName("setModel changes hardware model")
        void setModel_changesModel() {
            String result = tools.setModel("SPECTRUM128K");

            verify(mockSpectrum).selectHardwareModel(MachineTypes.SPECTRUM128K);
            verify(mockSpectrum).resetImmediately();
            verify(mockSpectrum).startEmulation();
            assertTrue(result.contains("\"success\": true"));
            assertTrue(result.contains("\"model\": \"SPECTRUM128K\""));
        }

        @Test
        @DisplayName("setModel returns error for invalid model")
        void setModel_invalidModel() {
            String result = tools.setModel("INVALID_MODEL");

            assertTrue(result.contains("\"success\": false"));
            assertTrue(result.contains("Valid models"));
        }

        @Test
        @DisplayName("setModel returns success when already set to same model")
        void setModel_alreadySameModel() {
            String result = tools.setModel("SPECTRUM48K");

            assertTrue(result.contains("\"success\": true"));
            assertTrue(result.contains("Already model"));
        }
    }

    // =========================================================================
    // Tape/ROM Tests
    // =========================================================================

    @Nested
    @DisplayName("Tape and ROM Operations")
    class TapeRomTests {

        @Test
        @DisplayName("loadTape returns error for non-existent file")
        void loadTape_fileNotFound() {
            String result = tools.loadTape("/nonexistent.tzx");

            assertTrue(result.contains("\"success\": false"));
            assertTrue(result.contains("File not found"));
        }

        @Test
        @DisplayName("loadTape starts fast ROM auto-loading for TAP files")
        void loadTape_fastLoadsTap() throws IOException {
            assertTapeFastLoading(".tap");
        }

        @Test
        @DisplayName("loadTape starts fast ROM auto-loading for TZX files")
        void loadTape_fastLoadsTzx() throws IOException {
            assertTapeFastLoading(".tzx");
        }

        @Test
        @DisplayName("Load tape rejects invalid model without inserting tape")
        void loadTapeRejectsInvalidModelWithoutInsertingTape() throws IOException {
            File tapeFile = File.createTempFile("mcp-test", ".tap");
            try {
                String result = tools.loadTape(tapeFile.getAbsolutePath(), "invalid");
                assertTrue(result.contains("\"success\": false"), result);
                verify(mockTape, never()).insert(any());
                verify(mockSpectrum, never()).selectHardwareModel(any());
            } finally {
                tapeFile.delete();
            }
        }

        @Test
        @DisplayName("Load tape resumes playback when rom waits after header")
        void loadTapeResumesPlaybackWhenRomWaitsAfterHeader() throws IOException {
            File tapeFile = File.createTempFile("mcp-test", ".tzx");
            try {
                settings.setTapeSettings(new ObjectFactory().createTapeSettingsType());
                settings.getTapeSettings().setAutoLoadTape(true);
                when(mockTape.insert(tapeFile)).thenReturn(true);
                when(mockTape.getSelectedBlock()).thenReturn(0, 1);
                when(mockTape.getTapeFilename()).thenReturn(tapeFile);
                when(mockZ80.getRegPC()).thenReturn(0x05ed);
                when(mockMemory.isSpectrumRom()).thenReturn(true);
                when(mockSpectrum.isPaused()).thenReturn(false);
                tools.loadTape(tapeFile.getAbsolutePath());
                verify(mockTape, timeout(1000)).play(true);
            } finally {
                tapeFile.delete();
            }
        }

        private void assertTapeFastLoading(String extension) throws IOException {
            File tapeFile = File.createTempFile("mcp-test", extension);
            try {
                settings.setTapeSettings(new ObjectFactory().createTapeSettingsType());
                settings.getTapeSettings().setAutoLoadTape(true);
                when(mockTape.insert(tapeFile)).thenReturn(true);
                when(mockTape.getSelectedBlock()).thenReturn(0, 1);
                when(mockTape.getTapeFilename()).thenReturn(tapeFile);
                when(mockZ80.getRegPC()).thenReturn(0x8000);
                when(mockSpectrum.isPaused()).thenReturn(true, false);

                String result = tools.loadTape(tapeFile.getAbsolutePath());

                assertTrue(result.contains("\"success\": true"));
                assertTrue(result.contains("\"loading\": \"fast\""));
                verify(mockSpectrum).autoLoadTape();
                verify(mockSpectrum).startEmulation();
                verify(mockTape, timeout(1000)).play(true);
            } finally {
                tapeFile.delete();
            }
        }

        @Test
        @DisplayName("Stop tape cancels pending automatic playback")
        void stopTapeCancelsPendingAutomaticPlayback() throws Exception {
            File tapeFile = File.createTempFile("mcp-test", ".tap");
            try {
                settings.setTapeSettings(new ObjectFactory().createTapeSettingsType());
                settings.getTapeSettings().setAutoLoadTape(true);
                when(mockTape.insert(tapeFile)).thenReturn(true);
                when(mockTape.getTapeFilename()).thenReturn(tapeFile);
                when(mockSpectrum.isPaused()).thenReturn(false);
                when(mockZ80.getRegPC()).thenReturn(0x8000);
                AtomicBoolean bootstrapFinished = new AtomicBoolean();
                CountDownLatch polled = new CountDownLatch(1);
                when(mockTape.getSelectedBlock()).thenAnswer(invocation -> {
                    if (Thread.currentThread().getName().equals("SpectrumMcpTapeAutoPlay")) {
                        polled.countDown();
                    }
                    return bootstrapFinished.get() ? 1 : 0;
                });

                tools.loadTape(tapeFile.getAbsolutePath());
                assertTrue(polled.await(1, TimeUnit.SECONDS));
                tools.stopTape();
                bootstrapFinished.set(true);

                verify(mockTape, after(100).never()).play(true);
            } finally {
                tapeFile.delete();
            }
        }

        @Test
        @DisplayName("playTape returns error when no tape loaded")
        void playTape_noTapeLoaded() {
            when(mockTape.isTapeReady()).thenReturn(false);

            String result = tools.playTape();

            assertTrue(result.contains("\"success\": false"));
            assertTrue(result.contains("No tape loaded"));
        }

        @Test
        @DisplayName("Play tape reports end of tape")
        void playTapeReportsEndOfTape() {
            when(mockTape.isTapeReady()).thenReturn(true);
            when(mockTape.isAtEnd()).thenReturn(true);
            String result = tools.playTape();
            assertTrue(result.contains("Tape is at the end"), result);
            verify(mockTape, never()).play(true);
        }

        @Test
        @DisplayName("stopTape stops tape playback")
        void stopTape_stopsPlayback() {
            String result = tools.stopTape();

            verify(mockTape).stop();
            assertTrue(result.contains("\"success\": true"));
        }

        @Test
        @DisplayName("insertRom returns error for non-existent file")
        void insertRom_fileNotFound() {
            String result = tools.insertRom("/nonexistent.rom");

            assertTrue(result.contains("\"success\": false"));
            assertTrue(result.contains("File not found"));
        }

        @Test
        @DisplayName("ejectRom ejects the IF2 ROM")
        void ejectRom_ejectsRom() {
            String result = tools.ejectRom();

            verify(mockSpectrum).ejectIF2Rom();
            assertTrue(result.contains("\"success\": true"));
        }

        @Test
        @DisplayName("isRomInserted returns insertion status")
        void isRomInserted_returnsStatus() {
            when(mockSpectrum.isIF2RomInserted()).thenReturn(true);

            String result = tools.isRomInserted();

            assertTrue(result.contains("\"inserted\": true"));
        }
    }

    // =========================================================================
    // Screen Tests
    // =========================================================================

    @Nested
    @DisplayName("Screen Operations")
    class ScreenTests {

        @Test
        @DisplayName("getScreenText returns 24x32 grid structure")
        void getScreenText_returnsGrid() {
            mockBitmapScreen(32, new byte[8], (byte) 0x54);

            String result = tools.getScreenText();

            assertNotNull(result);
            assertTrue(result.contains("\"rows\":"));
            // Should contain 24 rows x 32 cols = 768 cells
            int cellCount = result.split("\"ch\":").length - 1;
            assertEquals(24 * 32, cellCount, "Should have 24 rows x 32 cols = 768 cells");

            // A blank bitmap glyph is the ROM space character.
            assertTrue(result.contains("\"ch\": \" \""), "Should have space characters");

            // 0x54 has ink 4, paper 2, and the Spectrum BRIGHT bit (bit 6).
            assertTrue(result.contains("\"ink\": 12"), "Should decode bright ink");
            assertTrue(result.contains("\"paper\": 10"), "Should decode bright paper");
            assertTrue(result.contains("\"bright\": true"), "Should decode bright from attribute byte");
        }

        @Test
        @DisplayName("getScreenText escapes JSON special characters")
        void getScreenText_escapesJsonCharacters() throws Exception {
            mockBitmapScreen(34, new byte[]{0x00, 0x24, 0x24, 0x00, 0x00, 0x00, 0x00, 0x00}, (byte) 0x07);

            String result = tools.getScreenText();
            JsonNode screen = new ObjectMapper().readTree(result);

            assertEquals("\"", screen.path("rows").get(0).get(0).path("ch").asText());
        }

        @Test
        @DisplayName("Get screen text compact returns escaped lines without attributes")
        void getScreenTextCompactReturnsEscapedLinesWithoutAttributes() throws Exception {
            mockBitmapScreen(34, new byte[]{0x00, 0x24, 0x24, 0x00, 0x00, 0x00, 0x00, 0x00}, (byte) 0x07);
            JsonNode screen = new ObjectMapper().readTree(tools.getScreenText("text"));
            assertEquals(24, screen.path("lines").size());
            assertEquals(32, screen.path("lines").get(0).asText().length());
            assertTrue(screen.path("lines").get(0).asText().startsWith("\""));
            assertFalse(screen.has("rows"));
            verify(mockMemory, never()).readScreenByte(intThat(address -> address >= 0x1800));
            assertTrue(tools.getScreenText("invalid").contains("\"success\": false"));
        }

        private void mockBitmapScreen(int characterCode, byte[] glyph, byte attribute) {
            doAnswer(invocation -> {
                int address = invocation.getArgument(0);
                if (address == 0x5c36) {
                    return (byte) 0x00;
                }
                if (address == 0x5c37) {
                    return (byte) 0x3c;
                }
                int glyphOffset = address - (0x3c00 + characterCode * 8);
                return glyphOffset >= 0 && glyphOffset < glyph.length ? glyph[glyphOffset] : (byte) 0;
            }).when(mockMemory).readByte(anyInt());

            doAnswer(invocation -> {
                int address = invocation.getArgument(0);
                if (address >= 0x1800) {
                    return attribute;
                }
                int scanline = address >>> 8;
                return address < 0x0800 && (address & 0xff) == 0 && scanline < glyph.length
                        ? glyph[scanline] : (byte) 0;
            }).when(mockMemory).readScreenByte(anyInt());
        }

        @Test
        @DisplayName("getScreenImage returns error when tvImage is null")
        void getScreenImage_nullTvImage() {
            when(mockSpectrum.captureScreenMemory(0)).thenReturn(null);

            String result = tools.getScreenImage();

            assertTrue(result.contains("\"success\": false"));
            assertTrue(result.contains("not available"));
        }

        @Test
        @DisplayName("getScreenImage returns base64 PNG data")
        void getScreenImage_returnsBase64Png() throws Exception {
            // Create a small test image
            BufferedImage testImage = new BufferedImage(256, 192, BufferedImage.TYPE_INT_RGB);
            when(mockSpectrum.captureScreenMemory(0)).thenReturn(testImage);

            String result = tools.getScreenImage();

            assertTrue(result.contains("\"success\": true"));
            verify(mockSpectrum).captureScreenMemory(0);
            assertTrue(result.contains("\"format\": \"png\""));
            assertTrue(result.contains("\"data\": \""));

            // Verify the base64 data decodes to valid PNG
            String json = result;
            int dataStart = json.indexOf("\"data\": \"") + 9;
            int dataEnd = json.indexOf("\"", dataStart);
            String base64Data = json.substring(dataStart, dataEnd);
            byte[] pngBytes = Base64.getDecoder().decode(base64Data);
            BufferedImage decoded = ImageIO.read(new java.io.ByteArrayInputStream(pngBytes));
            assertNotNull(decoded, "Should decode to valid image");
        }

        @Test
        @DisplayName("getScreenImage rejects unsupported border sizes")
        void getScreenImage_rejectsUnsupportedBorderSize() {
            assertThrows(IllegalArgumentException.class, () -> tools.getScreenImage("invalid"));
        }
    }
}
