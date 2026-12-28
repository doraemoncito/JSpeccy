package service;

import java.io.File;
import java.util.Objects;

import machine.MachineTypes;
import machine.Spectrum;
import org.springframework.beans.factory.ObjectProvider;
import service.dto.SnapshotLoadOptions;
import service.dto.SnapshotLoadResult;
import service.dto.SnapshotSaveResult;
import snapshots.SnapshotException;
import snapshots.SnapshotFile;
import snapshots.SnapshotFactory;
import snapshots.SnapshotRZX;
import snapshots.SnapshotSZX;
import snapshots.SpectrumState;
import timemachine.RzxCodec;
import timemachine.RzxPlayback;
import timemachine.RzxRecording;
import utilities.Tape;

/**
 * Snapshot load/save operations shared by the GUI and the MCP tools.
 *
 * <p>Load centralizes the orchestration previously duplicated across the GUI drag-and-drop and
 * CLI paths: format detection, machine restore, and SZX embedded/linked tape insertion. Save reads
 * the machine state under the emulator lock and writes it through the snapshot format.
 *
 * <p>Caller-specific concerns stay with the caller: the GUI records recent files (before delegating)
 * and shows dialogs, while the MCP tools format JSON. Whether emulation resumes after a load is also
 * a caller decision. The remaining GUI/MCP differences inside the load itself are expressed through
 * {@link SnapshotLoadOptions}: the GUI inserts the SZX bundled tape, the MCP tools skip it and
 * cancel any pending tape bootstrap under the emulator lock.
 */
public class SnapshotService {

    private final SpectrumAccess spectrumAccess;

    /** Creates the service bound to the lazily-resolved emulator. */
    public SnapshotService(ObjectProvider<Spectrum> spectrumProvider) {
        this.spectrumAccess = new SpectrumAccess(spectrumProvider);
    }

    private SnapshotService(Spectrum fixedSpectrum) {
        this.spectrumAccess = new SpectrumAccess(fixedSpectrum);
    }

    /**
     * Creates a service bound to a fixed emulator instance, for callers that hold the
     * {@code Spectrum} directly instead of resolving it from the application context.
     */
    public static SnapshotService forSpectrum(Spectrum spectrum) {
        Objects.requireNonNull(spectrum, "spectrum");
        return new SnapshotService(spectrum);
    }

    /**
     * Loads a snapshot file ({@code .sna}, {@code .z80}, {@code .szx}, {@code .sp}, {@code .rzx}) with the
     * {@linkplain SnapshotLoadOptions#forGui() GUI defaults}: the machine is restored paused and an
     * SZX snapshot's embedded or linked tape is inserted.
     *
     * @param file the snapshot file to load
     * @return the typed load outcome
     */
    public SnapshotLoadResult load(File file) {
        return load(file, SnapshotLoadOptions.forGui());
    }

    /**
     * Loads a snapshot file ({@code .sna}, {@code .z80}, {@code .szx}, {@code .sp}, {@code .rzx}) and restores the
     * machine, pausing emulation first. The parse happens outside the emulator lock; the cancel hook
     * (if any), the stop, the optional SZX tape insertion and the state restore run inside it.
     *
     * @param file    the snapshot file to load
     * @param options caller-controlled load variations (SZX tape insertion, bootstrap cancel hook)
     * @return the typed load outcome
     */
    public SnapshotLoadResult load(File file, SnapshotLoadOptions options) {
        return load(file, options, null);
    }

    /** Loads a snapshot or RZX Time Machine recording, optionally overriding its inferred model. */
    public SnapshotLoadResult load(File file, SnapshotLoadOptions options, MachineTypes modelOverride) {
        Objects.requireNonNull(file, "file");
        Objects.requireNonNull(options, "options");
        if (!file.exists()) {
            return SnapshotLoadResult.fail(file.getPath(), "File not found: " + file.getPath());
        }

        final SnapshotFile snapshot;
        final SpectrumState state;
        final RzxRecording recording;
        try {
            snapshot = SnapshotFactory.getSnapshot(file);
            state = snapshot.load(file);
            recording = snapshot instanceof SnapshotRZX rzx ? rzx.getRecording() : null;
        } catch (SnapshotException e) {
            return SnapshotLoadResult.fail(file.getPath(), e.getMessage());
        } catch (IllegalArgumentException e) {
            return SnapshotLoadResult.fail(file.getPath(),
                    "Unknown format. Use .sna, .z80, .szx, .sp, or .rzx");
        }
        if (state == null && recording == null) {
            return SnapshotLoadResult.fail(file.getPath(), "The snapshot file did not contain a machine state");
        }

        Spectrum spectrum = spectrumAccess.spectrum();
        MachineTypes targetModel = modelOverride != null ? modelOverride
                : state != null ? state.getSpectrumModel() : spectrum.spectrumModel;
        if (recording != null && recording.tstatesAtStart() > targetModel.tstatesFrame) {
            return SnapshotLoadResult.fail(file.getPath(),
                    "RZX starting T-state is outside the selected machine frame");
        }
        String missingLinkedTape = null;
        synchronized (spectrum) {
            options.cancelPendingTapeAutoPlay().run();
            spectrum.stopEmulation();
            if (state != null && modelOverride != null) {
                state.setSpectrumModel(modelOverride);
            }
            if (state != null && options.insertSzxBundledTape() && snapshot instanceof SnapshotSZX szx) {
                missingLinkedTape = applyTape(spectrum.getTape(), szx);
            }
            if (state != null) {
                spectrum.setSpectrumState(state);
            } else if (modelOverride != null && spectrum.spectrumModel != modelOverride) {
                spectrum.selectHardwareModel(modelOverride);
            }
            if (recording != null) {
                spectrum.startRzxPlayback(new RzxPlayback(recording));
            }
        }
        return SnapshotLoadResult.ok(file.getPath(), spectrum.spectrumModel, missingLinkedTape);
    }

    /**
     * Saves the current machine state to a snapshot file selected by its extension.
     *
     * @param file the snapshot file to write
     * @return the typed save outcome
     */
    public SnapshotSaveResult save(File file) {
        Objects.requireNonNull(file, "file");
        final SnapshotFile snapshot;
        try {
            snapshot = SnapshotFactory.getSnapshot(file);
        } catch (IllegalArgumentException e) {
            return SnapshotSaveResult.fail(file.getPath(),
                    "Unknown format. Use .sna, .z80, .szx, .sp, or .rzx");
        }

        Spectrum spectrum = spectrumAccess.spectrum();
        if (snapshot instanceof SnapshotRZX) {
            final RzxRecording recording;
            try {
                synchronized (spectrum) {
                    recording = spectrum.isRzxRecording()
                            ? spectrum.stopRzxRecording() : spectrum.getTimeMachineRecording();
                }
                RzxCodec.write(file, recording.initialSnapshot(), recording.tstatesAtStart(), recording.frames());
            } catch (SnapshotException | IllegalStateException e) {
                return SnapshotSaveResult.fail(file.getPath(), e.getMessage());
            }
            return SnapshotSaveResult.ok(file.getPath());
        }

        final SpectrumState state;
        synchronized (spectrum) {
            state = spectrum.getSpectrumState();
        }
        try {
            snapshot.save(file, state);
        } catch (SnapshotException e) {
            return SnapshotSaveResult.fail(file.getPath(), e.getMessage());
        }
        return SnapshotSaveResult.ok(file.getPath());
    }

    /**
     * Inserts the tape carried by an SZX snapshot, preferring the embedded image over a linked file.
     *
     * @return the path of a linked tape file that does not exist, or {@code null} when the tape was
     *         inserted, the snapshot carries no tape, or no linked file is missing
     */
    private static String applyTape(Tape tape, SnapshotSZX szx) {
        if (szx.isTapeEmbedded()) {
            tape.eject();
            tape.insertEmbeddedTape(szx.getTapeName(), szx.getTapeExtension(),
                    szx.getTapeData(), szx.getTapeBlock());
            return null;
        }
        if (szx.isTapeLinked()) {
            File tapeLink = new File(szx.getTapeName());
            if (tapeLink.exists()) {
                tape.eject();
                tape.insert(tapeLink);
                tape.setSelectedBlock(szx.getTapeBlock());
                return null;
            }
            return szx.getTapeName();
        }
        return null;
    }
}
