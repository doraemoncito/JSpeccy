package machine;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import configuration.JSpeccySettings;
import mcp.JSpeccyMcpConfiguration;
import mcp.JSpeccyMcpTools;
import org.junit.jupiter.api.Test;
import snapshots.SpectrumState;
import utilities.Tape;

import javax.imageio.ImageIO;
import java.io.ByteArrayInputStream;
import java.time.Duration;
import java.util.Base64;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTimeoutPreemptively;
import static org.mockito.Mockito.*;

/** Regression coverage for restoring CPU state without applying a deferred startup reset. */
class SpectrumSnapshotRestoreTest {

    @Test
    void loadingSnapshotInvalidatesPreviouslyRenderedScreen() throws Exception {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        spectrum.redrawScreenMemory();
        var dirtyField = Spectrum.class.getDeclaredField("dirtyByte");
        dirtyField.setAccessible(true);
        assertTrue(!((boolean[]) dirtyField.get(spectrum))[0]);

        SpectrumState state = spectrum.getSpectrumState();
        state.getMemoryState().getPageRam(5)[0] ^= (byte) 0xff;
        state.setPortFE(2);
        spectrum.setSpectrumState(state);
        assertTrue(((boolean[]) dirtyField.get(spectrum))[0]);
        assertEquals(0xff000000 | Spectrum.Paleta48k[2],
                spectrum.captureScreenMemory(1).getRGB(0, 0));
    }

    @Test
    void screenCaptureDoesNotAlterRenderingPipeline() throws Exception {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        spectrum.getMemory().writeByte(0x4000, (byte) 0x80);
        spectrum.getMemory().writeByte(0x5800, (byte) 0x07);
        spectrum.invalidateScreen(true);
        var dirtyField = Spectrum.class.getDeclaredField("dirtyByte");
        dirtyField.setAccessible(true);
        boolean[] dirtyBefore = ((boolean[]) dirtyField.get(spectrum)).clone();
        var borderChanged = Spectrum.class.getDeclaredField("borderChanged");
        borderChanged.setAccessible(true);
        borderChanged.setBoolean(spectrum, true);
        var originalImage = spectrum.getInProgressImage();
        originalImage.setRGB(0, 0, 0x123456);
        JSpeccyMcpTools tools = new JSpeccyMcpTools(spectrum, settings);

        String[] modes = {"none", "standard", "full", "huge"};
        int[] left = {0, 32, 48, 64}, top = {0, 24, 48, 56};
        int[] widths = {256, 320, 352, 384}, heights = {192, 240, 296, 304};
        for (int i = 0; i < modes.length; i++) {
            JsonNode result = new ObjectMapper().readTree(tools.getScreenImage(modes[i]));
            assertTrue(result.get("success").asBoolean());
            var image = ImageIO.read(new ByteArrayInputStream(
                    Base64.getDecoder().decode(result.get("data").asText())));
            assertEquals(widths[i], image.getWidth());
            assertEquals(heights[i], image.getHeight());
            assertNotEquals(image.getRGB(left[i], top[i]), image.getRGB(left[i] + 1, top[i]));
            if (i > 0) {
                assertEquals(0xff123456, image.getRGB(left[i] - 32, top[i] - 24));
            }
            assertSame(originalImage, spectrum.getInProgressImage());
            assertArrayEquals(dirtyBefore, (boolean[]) dirtyField.get(spectrum));
            assertTrue(borderChanged.getBoolean(spectrum));
        }
    }

    @Test
    void screenCaptureMatchesRendererForFlashShadowScreensAndUlaPlus() throws Exception {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        var flashField = Spectrum.class.getDeclaredField("flash");
        flashField.setAccessible(true);
        for (MachineTypes model : new MachineTypes[]{MachineTypes.SPECTRUM48K, MachineTypes.SPECTRUM128K}) {
            spectrum.selectHardwareModel(model);
            spectrum.setBorderMode(0);
            SpectrumState state = spectrum.getSpectrumState();
            state.setULAPlusEnabled(false);
            int page = model == MachineTypes.SPECTRUM128K ? 7 : 5;
            if (page == 7) {
                state.setPort7ffd(8);
            }
            byte[] screen = state.getMemoryState().getPageRam(page);
            for (int i = 0; i < 0x1b00; i++) {
                screen[i] = (byte) (i * 37 + i / 17);
            }
            spectrum.setSpectrumState(state);
            for (int flash : new int[]{0x7f, 0xff}) {
                flashField.setInt(spectrum, flash);
                spectrum.redrawScreenMemory();
                var rendered = spectrum.getTvImage();
                var captured = spectrum.captureScreenMemory(0);
                assertArrayEquals(rendered.getRGB(0, 0, 256, 192, null, 0, 256),
                        captured.getRGB(0, 0, 256, 192, null, 0, 256));
            }
            int[] palette = new int[64];
            for (int i = 0; i < palette.length; i++) {
                palette[i] = i * 3;
            }
            state.setULAPlusEnabled(true);
            state.setULAPlusActive(true);
            state.setULAPlusPalette(palette);
            spectrum.setSpectrumState(state);
            spectrum.redrawScreenMemory();
            assertArrayEquals(spectrum.getTvImage().getRGB(0, 0, 256, 192, null, 0, 256),
                    spectrum.captureScreenMemory(0).getRGB(0, 0, 256, 192, null, 0, 256));
        }
    }

    @Test
    void screenMemoryWritePreservesPendingBorderRedraw() throws Exception {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        spectrum.setBorderMode(2);
        var borderChanged = Spectrum.class.getDeclaredField("borderChanged");
        borderChanged.setAccessible(true);
        borderChanged.setBoolean(spectrum, true);
        int oldByte = spectrum.getMemory().readByte(0x4000) & 0xff;
        String result = new JSpeccyMcpTools(spectrum, settings).writeMemory(
                "0x4000", String.format("%02x", oldByte ^ 0xff));
        assertTrue(result.contains("\"bytes_written\": 1"), result);
        assertTrue(borderChanged.getBoolean(spectrum));
    }

    @Test
    void screenCapturePreservesInterruptedFrameTiming() throws Exception {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegPC(0x8000);
        state.getZ80State().setIFF1(false);
        state.getZ80State().setIFF2(false);
        byte[] code = {0x21, 0x00, 0x04, 0x2b, 0x7c, (byte) 0xb5, 0x20, (byte) 0xfb, 0x00};
        System.arraycopy(code, 0, state.getMemoryState().getPageRam(2), 0, code.length);
        spectrum.setSpectrumState(state);
        spectrum.setMcpBreakpoint(0x8008);
        spectrum.generateFrame();
        var step = Spectrum.class.getDeclaredField("step");
        var nextEvent = Spectrum.class.getDeclaredField("nextEvent");
        step.setAccessible(true);
        nextEvent.setAccessible(true);
        int beforeStep = step.getInt(spectrum);
        int beforeNextEvent = nextEvent.getInt(spectrum);
        assertTrue(beforeStep > 0 && beforeStep < 6144);

        assertTrue(new JSpeccyMcpTools(spectrum, settings).getScreenImage("full")
                .contains("\"success\": true"));
        assertEquals(beforeStep, step.getInt(spectrum));
        assertEquals(beforeNextEvent, nextEvent.getInt(spectrum));
    }

    @Test
    void subroutineRestoresOriginalStackBankWithoutCorruptingNewBank() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM128K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegSP(0xc300);
        state.getZ80State().setIFF1(false);
        state.getZ80State().setIFF2(false);
        byte[] code = {0x01, (byte) 0xfd, 0x7f, 0x3e, 0x01,
                (byte) 0xed, 0x79, (byte) 0xc3, 0x07, (byte) 0x80};
        System.arraycopy(code, 0, state.getMemoryState().getPageRam(2), 0, code.length);
        state.getMemoryState().getPageRam(0)[0x300] = 0x11;
        state.getMemoryState().getPageRam(0)[0x301] = 0x22;
        state.getMemoryState().getPageRam(1)[0x300] = 0x33;
        state.getMemoryState().getPageRam(1)[0x301] = 0x44;
        spectrum.setSpectrumState(state);

        String result = new JSpeccyMcpTools(spectrum, settings).invokeSubroutine(
                "0x8000", "", "", "", "", "", "", "", "", "5", "", "");
        assertTrue(result.contains("\"returned\": false"), result);
        assertEquals(0x11, spectrum.getMemory().readByte(0, 0x300) & 0xff);
        assertEquals(0x22, spectrum.getMemory().readByte(0, 0x301) & 0xff);
        assertEquals(0x33, spectrum.getMemory().readByte(1, 0x300) & 0xff);
        assertEquals(0x44, spectrum.getMemory().readByte(1, 0x301) & 0xff);
    }

    @Test
    void subroutineJumpToSentinelIsNotReportedAsReturn() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegSP(0x7f00);
        state.getZ80State().setIFF1(false);
        state.getZ80State().setIFF2(false);
        byte[] code = {(byte) 0xc3, (byte) 0xff, (byte) 0xff};
        System.arraycopy(code, 0, state.getMemoryState().getPageRam(2), 0, code.length);
        spectrum.setSpectrumState(state);
        String result = new JSpeccyMcpTools(spectrum, settings).invokeSubroutine(
                "0x8000", "", "", "", "", "", "", "", "", "1", "", "");
        assertTrue(result.contains("\"returned\": false"), result);
    }

    @Test
    void acceleratedLoadingStopsExactlyAtBreakpoint() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        Tape tape = mock(Tape.class);
        when(tape.isTapePlaying()).thenReturn(true);
        spectrum.setTape(tape);
        spectrum.muteSound(true);
        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegPC(0x8000);
        state.getZ80State().setIFF1(false);
        state.getZ80State().setIFF2(false);
        state.getMemoryState().getPageRam(2)[0] = 0;
        spectrum.setSpectrumState(state);
        spectrum.setMcpBreakpoint(0x8001);
        spectrum.startEmulation();
        try {
            spectrum.acceleratedLoadingHeadless();
            assertTrue(spectrum.isPaused());
            assertEquals(0x8001, spectrum.getZ80().getRegPC());
            assertEquals(0x8001, spectrum.getMcpBreakpointHit().address());
            assertEquals(0, spectrum.getClock().getFrames());
            spectrum.generateFrame();
            assertEquals(1, spectrum.getClock().getFrames());
        } finally {
            spectrum.stopEmulation();
        }
    }

    @Test
    void acceleratedLoadingAllowsExternalPause() throws Exception {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        Tape tape = mock(Tape.class);
        CountDownLatch playing = new CountDownLatch(1);
        when(tape.isTapePlaying()).thenAnswer(invocation -> {
            playing.countDown();
            return true;
        });
        spectrum.setTape(tape);
        spectrum.muteSound(true);
        spectrum.startEmulation();
        var executor = Executors.newSingleThreadExecutor();
        try {
            var task = executor.submit(spectrum::acceleratedLoadingHeadless);
            assertTrue(playing.await(1, TimeUnit.SECONDS));
            assertTimeoutPreemptively(Duration.ofSeconds(2), () -> {
                new JSpeccyMcpTools(spectrum, settings).pauseEmulation();
                task.get(1, TimeUnit.SECONDS);
            });
            assertTrue(spectrum.isPaused());
        } finally {
            spectrum.stopEmulation();
            executor.shutdownNow();
        }
    }

    @Test
    void memoryWritesRejectReadOnlyRangesWithoutPartialWrites() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        JSpeccyMcpTools tools = new JSpeccyMcpTools(spectrum, settings);
        spectrum.getMemory().writeByte(0x4000, (byte) 0x55);
        assertTrue(tools.writeMemory("0x3fff", "aabb").contains("\"success\": false"));
        assertEquals(0x55, spectrum.getMemory().readByte(0x4000) & 0xff);
        assertTrue(tools.writeMemory("0x4000", "aa").contains("\"bytes_written\": 1"));
        assertEquals(0xaa, spectrum.getMemory().readByte(0x4000) & 0xff);

        spectrum.selectHardwareModel(MachineTypes.SPECTRUM16K);
        assertTrue(tools.writeMemory("0x8000", "aa").contains("\"success\": false"));
    }

    @Test
    void resetIsImmediateAndCancelsRunningTapeBootstrap() throws Exception {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        spectrum.autoLoadTape();
        spectrum.generateFrame();
        spectrum.getClock().restore(101, 0);
        spectrum.getZ80().setRegPC(0x8123);

        assertTrue(new JSpeccyMcpTools(spectrum, settings).reset().contains("\"success\": true"));
        assertEquals(0, spectrum.getZ80().getRegPC());
        assertEquals(0, spectrum.getClock().getFrames());
        spectrum.getMemory().writeByte(0x5c08, (byte) 0x55);
        spectrum.getMemory().writeByte(0x5c3b, (byte) 0x00);
        spectrum.getClock().restore(101, 0);
        Thread.sleep(1300);
        assertEquals(0x55, spectrum.getMemory().readByte(0x5c08) & 0xff);
        assertEquals(0, spectrum.getMemory().readByte(0x5c3b) & 0x20);
    }

    @Test
    void subroutineUsesCurrentRegistersAndRecognizesReturnAtLimitFromHalt() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegPC(0x8000);
        state.getZ80State().setRegSP(0x7f00);
        state.getZ80State().setRegA(0x11);
        state.getZ80State().setIFF1(false);
        state.getZ80State().setIFF2(false);
        byte[] ram = state.getMemoryState().getPageRam(2);
        ram[0] = 0x32;
        ram[1] = 0x00;
        ram[2] = (byte) 0x90;
        ram[3] = (byte) 0xc9;
        spectrum.setSpectrumState(state);
        spectrum.setMcpBreakpoint(0x8000);
        spectrum.generateFrame();
        spectrum.getZ80().setRegA(0x66);
        spectrum.getZ80().setHalted(true);

        String result = new JSpeccyMcpTools(spectrum, settings).invokeSubroutine(
                "0x8000", "", "", "", "", "", "", "", "", "2", "0x9000", "1");
        assertTrue(result.contains("\"returned\": true"), result);
        assertEquals(0x66, spectrum.getMemory().readByte(0x9000) & 0xff);
        assertTrue(spectrum.getZ80().isHalted());
        assertEquals(0x66, spectrum.getZ80().getRegA());
    }

    @Test
    void tracesAttributePrefixedInstructionsToTheirFirstByte() throws Exception {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegSP(0x7f00);
        state.getZ80State().setRegIX(0x9000);
        state.getZ80State().setRegA(0x42);
        state.getZ80State().setIFF1(false);
        state.getZ80State().setIFF2(false);
        byte[] ram = state.getMemoryState().getPageRam(2);
        byte[] program = {(byte) 0xdd, 0x77, 0, (byte) 0xdd, 0x7e, 0, (byte) 0xc9};
        System.arraycopy(program, 0, ram, 0, program.length);
        spectrum.setSpectrumState(state);
        spectrum.getZ80().restoreInstructionContext(0xdd, 0x1234);

        String result = new JSpeccyMcpTools(spectrum, settings).invokeSubroutine(
                "0x8000", "", "", "", "", "", "", "", "", "3", "0x9000", "1");
        JsonNode json = new ObjectMapper().readTree(result);
        assertTrue(json.path("returned").asBoolean(), result);
        assertEquals(3, json.path("instructions").asInt());
        assertEquals("0x8000", json.path("top_program_counters").get(0).path("pc").asText());
        assertEquals("0x8003", json.path("top_read_program_counters").get(0).path("pc").asText());
        assertEquals(0xdd, spectrum.getZ80().getPendingPrefixOpcode());
        assertEquals(0x1234, spectrum.getZ80().getInstructionAddress());
    }

    @Test
    void boundedTracesReportDroppedEventsAndResetCounters() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        spectrum.startMemoryReadTrace(0x8000, 1);
        for (int i = 0; i < 16387; i++) {
            spectrum.peek8(0x8000);
        }
        assertEquals(16384, spectrum.stopMemoryReadTrace().size());
        assertEquals(3, spectrum.getMemoryReadTraceDropped());

        spectrum.getClock().restore(0, 0);
        spectrum.getMemory().writeByte(0x4000, (byte) 1);
        spectrum.startMemoryWriteTrace(0x4000, 1);
        spectrum.startScreenWriteTrace();
        for (int i = 0; i < 16387; i++) {
            if (i % 2048 == 0) spectrum.getClock().restore(0, 0);
            spectrum.poke8(0x4000, i & 1);
        }
        assertEquals(16384, spectrum.stopMemoryWriteTrace().size());
        assertEquals(3, spectrum.getMemoryWriteTraceDropped());
        assertEquals(16384, spectrum.stopScreenWriteTrace().size());
        assertEquals(3, spectrum.getScreenWriteTraceDropped());
        spectrum.startMemoryReadTrace(0x8000, 1);
        spectrum.startMemoryWriteTrace(0x4000, 1);
        spectrum.startScreenWriteTrace();
        assertEquals(0, spectrum.getMemoryReadTraceDropped());
        assertEquals(0, spectrum.getMemoryWriteTraceDropped());
        assertEquals(0, spectrum.getScreenWriteTraceDropped());
        spectrum.stopMemoryReadTrace();
        spectrum.stopMemoryWriteTrace();
        spectrum.stopScreenWriteTrace();
    }

    @Test
    void subroutineTemporarilySuspendsAndPreservesBreakpoints() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegPC(0x8000);
        state.getZ80State().setRegSP(0x7f00);
        state.getZ80State().setIFF1(false);
        state.getZ80State().setIFF2(false);
        state.getMemoryState().getPageRam(2)[0] = 0x00;
        state.getMemoryState().getPageRam(2)[1] = (byte) 0xc9;
        spectrum.setSpectrumState(state);
        spectrum.setMcpBreakpoint(0x8001);

        int[] timeouts = {0};
        ClockTimeoutListener listener = () -> timeouts[0]++;
        spectrum.getClock().addClockTimeoutListener(listener);
        spectrum.getClock().setTimeout(100);
        try {
            String result = new JSpeccyMcpTools(spectrum, settings).invokeSubroutine(
                    "0x8000", "", "", "", "", "", "", "", "", "20", "", "");
            assertTrue(result.contains("\"returned\": true"), result);
            assertEquals(0, timeouts[0]);
            assertEquals(100, spectrum.getClock().getTimeout());
            spectrum.getClock().addTstates(99);
            assertEquals(0, timeouts[0]);
            spectrum.getClock().addTstates(1);
            assertEquals(1, timeouts[0]);
        } finally {
            spectrum.getClock().removeClockTimeoutListener(listener);
        }
        assertEquals(0x8001, spectrum.getZ80().getExecutionBreakpoint());
        spectrum.generateFrame();
        assertEquals(0x8001, spectrum.getZ80().getRegPC());
        assertEquals(0x8001, spectrum.getMcpBreakpointHit().address());
    }

    @Test
    void breakpointStopsBeforeInstructionAndResumesSameFrame() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegPC(0x8000);
        state.getZ80State().setIFF1(false);
        state.getZ80State().setIFF2(false);
        state.getZ80State().setHalted(false);
        byte[] ram = state.getMemoryState().getPageRam(2);
        ram[0] = 0x3e; // LD A,42
        ram[1] = 0x42;
        ram[2] = 0x32; // LD (9000),A
        ram[3] = 0x00;
        ram[4] = (byte) 0x90;
        ram[5] = (byte) 0xc3; // JP 8002
        ram[6] = 0x02;
        ram[7] = (byte) 0x80;
        ram[0x1000] = 0;
        spectrum.setSpectrumState(state);

        spectrum.getZ80().setBreakpoint(0x0008, true);
        spectrum.setMcpBreakpoint(0x0008);
        spectrum.clearMcpBreakpoint(0x0008);
        assertTrue(spectrum.getZ80().isBreakpoint(0x0008), "firmware breakpoint must remain armed");
        spectrum.setMcpBreakpoint(0x8002);
        String stepResult = new JSpeccyMcpTools(spectrum, settings).step();

        assertTrue(stepResult.contains("\"stopped\": \"breakpoint\""), stepResult);
        assertEquals(0x8002, spectrum.getZ80().getRegPC());
        assertEquals(0x42, spectrum.getZ80().getRegA());
        assertEquals(0, spectrum.getMemory().readByte(0x9000));
        assertEquals(0, spectrum.getClock().getFrames());
        assertTrue(spectrum.getClock().getTstates() > 0);
        assertEquals(0x8002, spectrum.getMcpBreakpointHit().cpuState().getRegPC());
        assertEquals(0x32, spectrum.getMcpBreakpointHit().opcode());

        spectrum.generateFrame();
        assertEquals(0x42, spectrum.getMemory().readByte(0x9000) & 0xff);
        assertEquals(1, spectrum.getClock().getFrames());
    }

    /** Uses a HALT opcode at the restored program counter to detect an unexpected reset. */
    @Test
    void restoredSnapshotIsNotResetOnItsFirstFrame() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        spectrum.reset();

        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegPC(0x8000);
        state.getZ80State().setIFF1(false);
        state.getZ80State().setIFF2(false);
        state.getZ80State().setHalted(false);
        // Place HALT in RAM so executing the first restored frame proves PC was preserved.
        byte[] ramPage = state.getMemoryState().getPageRam(2);
        assertNotNull(ramPage);
        ramPage[0] = 0x76;

        spectrum.setSpectrumState(state);
        spectrum.generateFrame();

        assertTrue(spectrum.getZ80().getZ80State().isHalted(),
                "the first restored frame should execute the HALT instruction at 0x8000");
    }
}