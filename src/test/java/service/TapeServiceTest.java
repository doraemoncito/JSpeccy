package service;

import machine.MachineTypes;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import service.dto.OperationResult;
import service.dto.TapeLoadOptions;
import service.dto.TapeLoadResult;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

class TapeServiceTest extends AbstractServiceTest {

    private TapeService createService() {
        settings.getTapeSettings().setAutoLoadTape(false);
        return new TapeService(spectrumProvider, settingsProvider, cancellation);
    }

    @Test
    @DisplayName("Load reports missing files")
    void loadReportsMissingFiles(@TempDir Path directory) {
        TapeService service = createService();
        File missing = directory.resolve("nope.tap").toFile();

        TapeLoadResult result = service.loadTape(missing, null);

        assertFalse(result.success());
        assertTrue(result.error().contains("File not found"), result.error());
    }

    @Test
    @DisplayName("Inserts tape without auto load")
    void insertsTapeWithoutAutoLoad(@TempDir Path directory) throws IOException {
        TapeService service = createService();
        File tape = writeMinimalTap(directory, "game.tap");

        TapeLoadResult result = service.loadTape(tape, null);

        assertTrue(result.success(), result.error());
        assertNull(result.loading());
        assertTrue(spectrum.getTape().isTapeInserted());
        assertTrue(spectrum.getTape().isTapeReady());
        assertEquals(tape, spectrum.getTape().getTapeFilename());
    }

    @Test
    @DisplayName("Load switches hardware model when requested")
    void loadSwitchesHardwareModelWhenRequested(@TempDir Path directory) throws IOException {
        TapeService service = createService();
        File tape = writeMinimalTap(directory, "128k.tap");

        TapeLoadResult result = service.loadTape(tape, MachineTypes.SPECTRUM128K);

        assertTrue(result.success(), result.error());
        assertEquals(MachineTypes.SPECTRUM128K, spectrum.getSpectrumModel());
    }

    @Test
    @DisplayName("Schedules fast auto load when enabled")
    void schedulesFastAutoLoadWhenEnabled(@TempDir Path directory) throws IOException {
        settings.getTapeSettings().setAutoLoadTape(true);
        TapeService service = new TapeService(spectrumProvider, settingsProvider, cancellation);
        File tape = writeMinimalTap(directory, "auto.tap");

        TapeLoadResult result = service.loadTape(tape, null);

        try {
            assertTrue(result.success(), result.error());
            assertEquals("fast", result.loading());
        } finally {
            // Bumps the generation counter so the bootstrap waiter thread stops polling.
            service.stopTape();
        }
    }

    @Test
    @DisplayName("Play then stop tape")
    void playThenStopTape(@TempDir Path directory) throws IOException {
        TapeService service = createService();
        File tape = writeMinimalTap(directory, "play.tap");
        service.loadTape(tape, null);

        OperationResult played = service.playTape();

        assertTrue(played.success(), played.error());
        assertTrue(spectrum.getTape().isTapePlaying());

        OperationResult stopped = service.stopTape();

        assertTrue(stopped.success(), stopped.error());
        assertFalse(spectrum.getTape().isTapePlaying());
    }

    @Test
    @DisplayName("Play fails without tape")
    void playFailsWithoutTape() {
        TapeService service = createService();

        OperationResult result = service.playTape();

        assertFalse(result.success());
        assertFalse(result.error().isEmpty());
    }

    @Test
    @DisplayName("Eject tape")
    void ejectTape(@TempDir Path directory) throws IOException {
        TapeService service = createService();
        File tape = writeMinimalTap(directory, "eject.tap");
        service.loadTape(tape, null);

        assertTrue(service.ejectTape());
        assertFalse(spectrum.getTape().isTapeInserted());
        assertFalse(service.ejectTape());
    }

    @Test
    @DisplayName("Rom insert eject round trip")
    void romInsertEjectRoundTrip(@TempDir Path directory) throws IOException {
        TapeService service = createService();
        File rom = directory.resolve("cartridge.rom").toFile();
        Files.write(rom.toPath(), new byte[16]);

        assertTrue(service.insertRom(rom));
        assertTrue(service.isRomInserted());

        service.ejectRom();
        assertFalse(service.isRomInserted());
    }

    @Test
    @DisplayName("Gui load sets no fast loading and leaves emulation paused")
    void guiLoadSetsNoFastLoadingAndLeavesEmulationPaused(@TempDir Path directory) throws IOException {
        settings.getTapeSettings().setAutoLoadTape(true);
        TapeService service = createService();
        File tape = writeMinimalTap(directory, "gui.tap");

        TapeLoadResult result = service.loadTape(tape, null, TapeLoadOptions.forGui());

        assertTrue(result.success(), result.error());
        assertNull(result.loading(), "GUI loads never report fast loading");
        assertTrue(spectrum.getTape().isTapeInserted());
        assertTrue(spectrum.isPaused(), "GUI load never resumes emulation");
    }

    @Test
    @DisplayName("MCP fast load resumes emulation")
    void mcpFastLoadResumesEmulation(@TempDir Path directory) throws IOException {
        settings.getTapeSettings().setAutoLoadTape(true);
        TapeService service = new TapeService(spectrumProvider, settingsProvider, cancellation);
        File tape = writeMinimalTap(directory, "mcp.tap");

        TapeLoadResult result = service.loadTape(tape, null, TapeLoadOptions.forMcp());

        try {
            assertTrue(result.success(), result.error());
            assertEquals("fast", result.loading());
            assertFalse(spectrum.isPaused(), "MCP fast load resumes emulation");
        } finally {
            // Bumps the shared generation counter so the bootstrap waiter thread stops polling.
            service.stopTape();
        }
    }

    @Test
    @DisplayName("MCP fast load skips non TAP tzx images")
    void mcpFastLoadSkipsNonTapTzxImages(@TempDir Path directory) throws IOException {
        settings.getTapeSettings().setAutoLoadTape(true);
        TapeService service = new TapeService(spectrumProvider, settingsProvider, cancellation);
        File csw = directory.resolve("game.csw").toFile();
        Files.write(csw.toPath(), new byte[0]);

        TapeLoadResult result = service.loadTape(csw, null, TapeLoadOptions.forMcp());

        assertTrue(result.success(), result.error());
        assertNull(result.loading(), "MCP auto-loads only .tap/.tzx images");
        assertTrue(spectrum.isPaused());
    }

    @Test
    @DisplayName("Auto load disabled loads plainly for both callers")
    void autoLoadDisabledLoadsPlainlyForBothCallers(@TempDir Path directory) throws IOException {
        // createService() leaves autoLoadTape disabled.
        TapeService service = createService();
        File tape = writeMinimalTap(directory, "plain.tap");

        TapeLoadResult mcp = service.loadTape(tape, null, TapeLoadOptions.forMcp());
        assertTrue(mcp.success(), mcp.error());
        assertNull(mcp.loading());

        TapeLoadResult gui = service.loadTape(tape, null, TapeLoadOptions.forGui());
        assertTrue(gui.success(), gui.error());
        assertNull(gui.loading());
        assertTrue(spectrum.isPaused());
    }

    @Test
    @DisplayName("Stop tape bumps the shared cancellation counter")
    void stopTapeBumpsTheSharedCancellationCounter() {
        TapeService service = createService();
        long before = cancellation.current();

        service.stopTape();

        assertTrue(cancellation.current() > before);
    }

    /** Writes a minimal TAP image: one program header block plus one binary block. */
    private static File writeMinimalTap(Path directory, String name) throws IOException {
        byte[] data = new byte[]{0x21, 0x46, (byte) 0x80, (byte) 0xc3};
        byte[] header = new byte[17];
        System.arraycopy("TEST      ".getBytes(StandardCharsets.US_ASCII), 0, header, 1, 10);
        header[11] = (byte) data.length;
        header[12] = (byte) (data.length >>> 8);
        header[13] = 0;
        header[15] = (byte) data.length;
        header[16] = (byte) (data.length >>> 8);
        ByteArrayOutputStream tap = new ByteArrayOutputStream();
        writeTapBlock(tap, 0, header);
        writeTapBlock(tap, 255, data);
        File file = directory.resolve(name).toFile();
        Files.write(file.toPath(), tap.toByteArray());
        return file;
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
}