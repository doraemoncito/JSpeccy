package service;

import machine.MachineTypes;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import service.dto.SnapshotLoadOptions;
import service.dto.SnapshotLoadResult;
import service.dto.SnapshotSaveResult;
import snapshots.MemoryState;
import snapshots.SnapshotSNA;
import snapshots.SnapshotSZX;
import snapshots.SpectrumState;
import timemachine.RzxCodec;
import timemachine.RzxFrame;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.concurrent.atomic.AtomicInteger;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class SnapshotServiceTest extends AbstractServiceTest {

    @Test
    @DisplayName("Load reports missing files")
    void loadReportsMissingFiles(@TempDir Path directory) {
        SnapshotService service = new SnapshotService(spectrumProvider);
        File missing = directory.resolve("nope.sna").toFile();

        SnapshotLoadResult result = service.load(missing);

        assertFalse(result.success());
        assertTrue(result.error().contains("File not found"), result.error());
    }

    @Test
    @DisplayName("Load rejects unknown formats")
    void loadRejectsUnknownFormats(@TempDir Path directory) throws Exception {
        SnapshotService service = new SnapshotService(spectrumProvider);
        File unknown = directory.resolve("image.xyz").toFile();
        Files.write(unknown.toPath(), new byte[]{1, 2, 3});

        SnapshotLoadResult result = service.load(unknown);

        assertFalse(result.success());
        assertTrue(result.error().contains("Unknown format"), result.error());
    }

    @Test
    @DisplayName("Load restores CPU state from snapshot")
    void loadRestoresCpuStateFromSnapshot(@TempDir Path directory) throws Exception {
        SnapshotService service = new SnapshotService(spectrumProvider);
        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegA(0xBE);
        state.getZ80State().setRegH(0x12);
        state.getZ80State().setRegL(0x34);
        File snapshot = directory.resolve("known.sna").toFile();
        new SnapshotSNA().save(snapshot, state);

        SnapshotLoadResult result = service.load(snapshot);

        assertTrue(result.success(), result.error());
        assertEquals(MachineTypes.SPECTRUM48K, result.model());
        assertEquals(0xBE, spectrum.getZ80().getRegA());
        assertEquals(0x12, spectrum.getZ80().getRegH());
        assertEquals(0x34, spectrum.getZ80().getRegL());
        // 48K SNA files carry no program counter: SnapshotSNA deliberately
        // restores PC to the RETN address in the ROM (0x72) on load.
        assertEquals(0x72, spectrum.getZ80().getRegPC());
    }

    @Test
    @DisplayName("Load rejects truncated snapshots")
    void loadRejectsTruncatedSnapshots(@TempDir Path directory) throws Exception {
        SnapshotService service = new SnapshotService(spectrumProvider);
        File truncated = directory.resolve("short.sna").toFile();
        Files.write(truncated.toPath(), new byte[65552]);

        SnapshotLoadResult result = service.load(truncated);

        assertFalse(result.success());
        assertFalse(result.error().isEmpty());
    }

    @Test
    @DisplayName("Save produces a loadable snapshot")
    void saveProducesALoadableSnapshot(@TempDir Path directory) {
        SnapshotService service = new SnapshotService(spectrumProvider);
        File snapshot = directory.resolve("out.sna").toFile();

        SnapshotSaveResult saved = service.save(snapshot);

        assertTrue(saved.success(), saved.error());
        assertTrue(snapshot.isFile());
        assertTrue(service.load(snapshot).success());
    }

    @Test
    @DisplayName("Save rejects unknown formats")
    void saveRejectsUnknownFormats(@TempDir Path directory) {
        SnapshotService service = new SnapshotService(spectrumProvider);
        File unknown = directory.resolve("out.xyz").toFile();

        SnapshotSaveResult result = service.save(unknown);

        assertFalse(result.success());
        assertTrue(result.error().contains("Unknown format"), result.error());
    }

    @Test
    @DisplayName("Load inserts szx bundled tape for gui callers")
    void loadInsertsSzxBundledTapeForGuiCallers(@TempDir Path directory) throws Exception {
        SnapshotService service = new SnapshotService(spectrumProvider);
        File tape = writeMinimalTap(directory, "embedded.tap");
        File snapshot = writeSzxBundledTapeSnapshot(directory, "with-tape.szx", tape);
        // MCP settings enable autoLoadTape by default; the snapshot workflow must still only
        // insert the bundled tape, never auto-play it.
        assertTrue(settings.getTapeSettings().isAutoLoadTape());

        SnapshotLoadResult result = service.load(snapshot);

        assertTrue(result.success(), result.error());
        assertTrue(spectrum.getTape().isTapeReady());
        assertFalse(spectrum.getTape().isTapePlaying());
        assertTrue(spectrum.isPaused());
    }

    @Test
    @DisplayName("Load honors auto load tape flag off for szx bundled tape")
    void loadHonorsAutoLoadTapeFlagOffForSzxBundledTape(@TempDir Path directory) throws Exception {
        settings.getTapeSettings().setAutoLoadTape(false);
        SnapshotService service = new SnapshotService(spectrumProvider);
        File tape = writeMinimalTap(directory, "embedded.tap");
        File snapshot = writeSzxBundledTapeSnapshot(directory, "with-tape.szx", tape);

        SnapshotLoadResult result = service.load(snapshot);

        assertTrue(result.success(), result.error());
        assertTrue(spectrum.getTape().isTapeReady());
        assertFalse(spectrum.getTape().isTapePlaying());
    }

    @Test
    @DisplayName("Load skips szx bundled tape for MCP callers")
    void loadSkipsSzxBundledTapeForMcpCallers(@TempDir Path directory) throws Exception {
        SnapshotService service = new SnapshotService(spectrumProvider);
        File tape = writeMinimalTap(directory, "embedded.tap");
        File snapshot = writeSzxBundledTapeSnapshot(directory, "with-tape.szx", tape);

        SnapshotLoadResult result = service.load(snapshot, SnapshotLoadOptions.forMcp(() -> { }));

        assertTrue(result.success(), result.error());
        assertFalse(spectrum.getTape().isTapeReady(), "MCP loadSnapshot ignores SZX bundled tapes");
    }

    @Test
    @DisplayName("Load runs cancel hook only for successful loads")
    void loadRunsCancelHookOnlyForSuccessfulLoads(@TempDir Path directory) throws Exception {
        SnapshotService service = new SnapshotService(spectrumProvider);
        AtomicInteger cancellations = new AtomicInteger();
        File snapshot = directory.resolve("known.sna").toFile();
        new SnapshotSNA().save(snapshot, spectrum.getSpectrumState());

        SnapshotLoadResult loaded = service.load(snapshot,
                SnapshotLoadOptions.forMcp(cancellations::incrementAndGet));

        assertTrue(loaded.success(), loaded.error());
        assertEquals(1, cancellations.get());

        SnapshotLoadResult missing = service.load(directory.resolve("nope.sna").toFile(),
                SnapshotLoadOptions.forMcp(cancellations::incrementAndGet));

        assertFalse(missing.success());
        assertEquals(1, cancellations.get(), "cancel hook must not run for failed loads");
    }

    @Test
    @DisplayName("Save round trip restores model from szx")
    void saveRoundTripRestoresModelFromSzx(@TempDir Path directory) {
        // The emulator fills RAM with random bytes at reset, which makes SZX RAMP blocks
        // incompressible; the SZX reader rejects such blocks (SZX_RAMP_SIZE_ERROR). Zero the
        // live RAM so the service-written snapshot exercises the round trip itself.
        zeroLiveRamPages();
        SnapshotService service = new SnapshotService(spectrumProvider);
        File snapshot = directory.resolve("out.szx").toFile();

        SnapshotSaveResult saved = service.save(snapshot);
        assertTrue(saved.success(), saved.error());

        SnapshotLoadResult loaded = service.load(snapshot);

        assertTrue(loaded.success(), loaded.error());
        assertEquals(MachineTypes.SPECTRUM48K, loaded.model());
    }

    @Test
    @DisplayName("Load reports missing szx bundled tape for gui callers")
    void loadReportsMissingSzxBundledTapeForGuiCallers(@TempDir Path directory) throws Exception {
        SnapshotService service = new SnapshotService(spectrumProvider);
        // The linked tape path points at a file that does not exist: the GUI load must still
        // restore the snapshot but report the missing tape instead of silently ignoring it.
        File missingTape = directory.resolve("gone.tap").toFile();
        File snapshot = writeSzxLinkedTapeSnapshot(directory, "linked-missing.szx",
                missingTape.getAbsolutePath());

        SnapshotLoadResult result = service.load(snapshot);

        assertTrue(result.success(), result.error());
        assertEquals(missingTape.getAbsolutePath(), result.missingLinkedTape());
        assertFalse(spectrum.getTape().isTapeReady(), "the missing linked tape cannot be inserted");
    }

    @Test
    @DisplayName("Load inserts existing szx bundled tape and reports nothing missing")
    void loadInsertsExistingSzxBundledTapeAndReportsNothingMissing(@TempDir Path directory) throws Exception {
        SnapshotService service = new SnapshotService(spectrumProvider);
        File tape = writeMinimalTap(directory, "linked.tap");
        File snapshot = writeSzxLinkedTapeSnapshot(directory, "linked-present.szx",
                tape.getAbsolutePath());

        SnapshotLoadResult result = service.load(snapshot);

        assertTrue(result.success(), result.error());
        assertEquals("", result.missingLinkedTape());
        assertTrue(spectrum.getTape().isTapeReady());
    }

    @Test
    @DisplayName("Load never reports missing tape for MCP callers")
    void loadNeverReportsMissingTapeForMcpCallers(@TempDir Path directory) throws Exception {
        SnapshotService service = new SnapshotService(spectrumProvider);
        File missingTape = directory.resolve("gone.tap").toFile();
        File snapshot = writeSzxLinkedTapeSnapshot(directory, "linked-missing.szx",
                missingTape.getAbsolutePath());

        SnapshotLoadResult result = service.load(snapshot, SnapshotLoadOptions.forMcp(() -> { }));

        assertTrue(result.success(), result.error());
        assertEquals("", result.missingLinkedTape(), "MCP loadSnapshot ignores SZX bundled tapes");
    }

    @Test
    void loadRzxInfersMachineModelAndArmsPlayback(@TempDir Path directory) throws Exception {
        SnapshotService service = new SnapshotService(spectrumProvider);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM128K);
        SpectrumState state = spectrum.getSpectrumState();
        zeroRamPages(state);
        File recording = directory.resolve("game.rzx").toFile();
        RzxCodec.write(recording, state, 0, java.util.List.of(new RzxFrame(0, new byte[0])));
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);

        SnapshotLoadResult result = service.load(recording);

        assertTrue(result.success(), result.error());
        assertEquals(MachineTypes.SPECTRUM128K, result.model());
        assertEquals(MachineTypes.SPECTRUM128K, spectrum.getSpectrumModel());
        assertTrue(spectrum.isRzxPlaybackActive());
    }

    @Test
    void loadRzxHonorsExplicitMachineModelOverride(@TempDir Path directory) throws Exception {
        SnapshotService service = new SnapshotService(spectrumProvider);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM128K);
        SpectrumState state = spectrum.getSpectrumState();
        zeroRamPages(state);
        File recording = directory.resolve("override.rzx").toFile();
        RzxCodec.write(recording, state, 0, java.util.List.of(new RzxFrame(0, new byte[0])));

        SnapshotLoadResult result = service.load(recording, SnapshotLoadOptions.forGui(),
                MachineTypes.SPECTRUM48K);

        assertTrue(result.success(), result.error());
        assertEquals(MachineTypes.SPECTRUM48K, result.model());
        assertEquals(MachineTypes.SPECTRUM48K, spectrum.getSpectrumModel());
        assertTrue(spectrum.isRzxPlaybackActive());
    }

    @Test
    void saveRzxStopsAndWritesTheActiveTimeMachineRecording(@TempDir Path directory) {
        SnapshotService service = new SnapshotService(spectrumProvider);
        zeroLiveRamPages();
        spectrum.startRzxRecording();
        File recording = directory.resolve("capture.rzx").toFile();

        SnapshotSaveResult result = service.save(recording);

        assertTrue(result.success(), result.error());
        assertTrue(recording.isFile());
        assertFalse(spectrum.isRzxRecording());
        assertTrue(service.load(recording).success());
        assertTrue(spectrum.isRzxPlaybackActive());
    }

    @Test
    void saveRzxExportsAutomaticallyCapturedHistory(@TempDir Path directory) throws Exception {
        SnapshotService service = new SnapshotService(spectrumProvider);
        zeroLiveRamPages();
        spectrum.generateFrame();
        File recordingFile = directory.resolve("rolling-history.rzx").toFile();

        SnapshotSaveResult result = service.save(recordingFile);

        assertTrue(result.success(), result.error());
        assertFalse(spectrum.isRzxRecording());
        var savedRecording = RzxCodec.read(recordingFile);
        assertEquals(1, savedRecording.frames().size());
        assertEquals(MachineTypes.SPECTRUM48K, savedRecording.initialSnapshot().getSpectrumModel());
    }

    /** Writes an SZX snapshot carrying the given TAP file as an embedded tape. */
    private File writeSzxBundledTapeSnapshot(Path directory, String name, File tape) throws Exception {
        SnapshotSZX szx = new SnapshotSZX();
        szx.setTapeEmbedded(true);
        szx.setTapeName(tape.getAbsolutePath());
        szx.setTapeBlock(0);
        File snapshot = directory.resolve(name).toFile();
        SpectrumState state = spectrum.getSpectrumState();
        zeroRamPages(state);
        szx.save(snapshot, state);
        return snapshot;
    }

    /** Writes an SZX snapshot linking a tape at the given path; the SZX writer stores the path
     * without reading the file, so a nonexistent path produces a loadable "missing tape" snapshot. */
    private File writeSzxLinkedTapeSnapshot(Path directory, String name, String linkedTapePath)
            throws Exception {
        SnapshotSZX szx = new SnapshotSZX();
        szx.setTapeLinked(true);
        szx.setTapeName(linkedTapePath);
        szx.setTapeBlock(0);
        File snapshot = directory.resolve(name).toFile();
        SpectrumState state = spectrum.getSpectrumState();
        zeroRamPages(state);
        szx.save(snapshot, state);
        return snapshot;
    }

    /**
     * Replaces the 48K RAM pages of the given state with compressible zeros, sidestepping the
     * pre-existing SZX writer limitation with random (incompressible) RAM described in
     * {@link #zeroLiveRamPages()}.
     */
    private static void zeroRamPages(SpectrumState state) {
        MemoryState memory = state.getMemoryState();
        for (int page = 0; page < 8; page++) {
            memory.setPageRam(page, new byte[0x4000]);
        }
    }

    /**
     * Loads zeroed 48K RAM pages into the live emulator. The emulator fills RAM with random bytes
     * at reset; such pages do not compress, and the SZX reader rejects RAMP blocks whose payload
     * exceeds 0x4000 bytes once compressed (a pre-existing SnapshotSZX limitation unrelated to
     * the service layer). Zeroing keeps snapshot round-trip tests focused on the service.
     */
    private void zeroLiveRamPages() {
        SpectrumState state = spectrum.getSpectrumState();
        zeroRamPages(state);
        spectrum.setSpectrumState(state);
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
