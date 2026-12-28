package machine;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import configuration.JSpeccySettings;
import mcp.JSpeccyMcpConfiguration;
import mcp.JSpeccyMcpTools;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import snapshots.SpectrumState;
import snapshots.SnapshotSNA;
import snapshots.SnapshotException;
import utilities.Tape;

import javax.imageio.ImageIO;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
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
    @DisplayName("Accepts standard128k SNA and rejects short image")
    void acceptsStandard128kSnaAndRejectsShortImage(@TempDir Path directory) throws Exception {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM128K);
        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegPC(0x8123);
        state.getMemoryState().getPageRam(7)[3] = 0x42;
        SnapshotSNA sna = new SnapshotSNA();
        Path valid = directory.resolve("valid.sna");
        sna.save(valid.toFile(), state);
        assertEquals(131103, Files.size(valid));
        SpectrumState loaded = new SnapshotSNA().load(valid.toFile());
        assertEquals(MachineTypes.SPECTRUM128K, loaded.getSpectrumModel());
        assertEquals(0x8123, loaded.getZ80State().getRegPC());
        assertEquals(0x42, loaded.getMemoryState().getPageRam(7)[3]);

        Path shortImage = directory.resolve("short.sna");
        Files.write(shortImage, new byte[65552]);
        var error = org.junit.jupiter.api.Assertions.assertThrows(SnapshotException.class,
                () -> new SnapshotSNA().load(shortImage.toFile()));
        assertEquals("FILE_SIZE_ERROR", error.getMessage());
    }

    @Test
    @DisplayName("Snapshot captures the configured joystick before GUI initialization")
    void snapshotCapturesConfiguredJoystickBeforeGuiInitialization() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        settings.getKeyboardJoystickSettings().setJoystickModel(1);
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);

        SpectrumState state = spectrum.getSpectrumState();

        assertEquals(Keyboard.JoystickModel.KEMPSTON, state.getJoystick());
        spectrum.setSpectrumState(state);
        assertEquals(Keyboard.JoystickModel.KEMPSTON, spectrum.getJoystick());

        state.setJoystick(null);
        spectrum.setSpectrumState(state);
        assertEquals(Keyboard.JoystickModel.NONE, spectrum.getJoystick());
    }

    @Test
    @DisplayName("Autoloads TAP and tzx on128k model")
    void autoloadsTapAndTzxOn128kModel(@TempDir Path directory) throws Exception {
        byte[] text = "MCP 128K OK".getBytes(StandardCharsets.US_ASCII);
        ByteArrayOutputStream program = new ByteArrayOutputStream();
        int lineLength = text.length + 4;
        program.write(new byte[]{0, 10, (byte) lineLength, 0, (byte) 0xf5, '"'});
        program.write(text);
        program.write(new byte[]{'"', 13});
        byte[] basic = program.toByteArray();
        byte[] header = new byte[17];
        header[0] = 0;
        System.arraycopy("MCP TEST  ".getBytes(StandardCharsets.US_ASCII), 0, header, 1, 10);
        header[11] = (byte) basic.length;
        header[12] = (byte) (basic.length >>> 8);
        header[13] = 10;
        header[15] = (byte) basic.length;
        header[16] = (byte) (basic.length >>> 8);
        ByteArrayOutputStream tap = new ByteArrayOutputStream();
        writeTapBlock(tap, 0, header);
        writeTapBlock(tap, 255, basic);
        Path tapFile = directory.resolve("128k.tap");
        Files.write(tapFile, tap.toByteArray());
        ByteArrayOutputStream tzx = new ByteArrayOutputStream();
        tzx.write(new byte[]{'Z', 'X', 'T', 'a', 'p', 'e', '!', 0x1a, 1, 20});
        writeTzxBlock(tzx, 0, header);
        byte[] tzxBasic = basic.clone();
        System.arraycopy("TZX 128K OK".getBytes(StandardCharsets.US_ASCII), 0, tzxBasic, 6, text.length);
        writeTzxBlock(tzx, 255, tzxBasic);
        Path tzxFile = directory.resolve("128k.tzx");
        Files.write(tzxFile, tzx.toByteArray());

        JSpeccyMcpConfiguration configuration = new JSpeccyMcpConfiguration();
        JSpeccySettings settings = configuration.mcpSettings();
        Spectrum spectrum = configuration.mcpSpectrum(settings);
        JSpeccyMcpTools tools = new JSpeccyMcpTools(spectrum, settings);
        try {
            Path[] tapes = {tapFile, tzxFile};
            String[] expected = {"MCP 128K OK", "TZX 128K OK"};
            for (int i = 0; i < tapes.length; i++) {
                Path tapeFile = tapes[i];
                assertTrue(tools.loadTape(tapeFile.toString(), "SPECTRUM128K").contains("\"success\": true"));
                assertEquals(MachineTypes.SPECTRUM128K, spectrum.getSpectrumModel());
                long deadline = System.nanoTime() + TimeUnit.SECONDS.toNanos(15);
                String screen;
                do {
                    Thread.sleep(100);
                    screen = tools.getScreenText("text");
                } while (!screen.contains(expected[i]) && System.nanoTime() < deadline);
                assertTrue(screen.contains(expected[i]), screen + " " + tools.getStatus());
            }
        } finally {
            spectrum.stopEmulation();
        }
    }

    private static void writeTzxBlock(ByteArrayOutputStream tzx, int flag, byte[] data) {
        tzx.write(0x10);
        tzx.write(0xe8);
        tzx.write(3);
        writeTapBlock(tzx, flag, data);
    }

    private static void writeTapBlock(ByteArrayOutputStream tap, int flag, byte[] data) {
        int length = data.length + 2;
        tap.write(length & 255);
        tap.write(length >>> 8);
        tap.write(flag);
        int checksum = flag;
        for (byte value : data) {
            tap.write(value);
            checksum ^= value & 255;
        }
        tap.write(checksum);
    }

    @Test
    @DisplayName("Loading snapshot invalidates previously rendered screen")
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
    @DisplayName("Screen capture does not alter rendering pipeline")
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
    @DisplayName("Screen capture matches renderer for flash shadow screens and ula plus")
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
    @DisplayName("Screen memory write preserves pending border redraw")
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
    @DisplayName("Screen capture preserves interrupted frame timing")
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
    @DisplayName("Subroutine restores original stack bank without corrupting new bank")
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
    @DisplayName("Subroutine jump to sentinel is not reported as return")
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
    @DisplayName("Accelerated loading stops exactly at breakpoint")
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
    @DisplayName("Accelerated loading allows external pause")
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
    @DisplayName("Memory writes reject read only ranges without partial writes")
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
    @DisplayName("Reset is immediate and cancels running tape bootstrap")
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
    @DisplayName("Subroutine uses current registers and recognizes return at limit from halt")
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
    @DisplayName("Traces attribute prefixed instructions to their first byte")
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
    @DisplayName("Bounded traces report dropped events and reset counters")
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
    @DisplayName("Subroutine temporarily suspends and preserves breakpoints")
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
    @DisplayName("Breakpoint stops before instruction and resumes same frame")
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
    @DisplayName("Restored snapshot is not reset on its first frame")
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