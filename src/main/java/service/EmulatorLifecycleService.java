package service;

import java.util.Objects;

import machine.MachineTypes;
import machine.Spectrum;
import org.springframework.beans.factory.ObjectProvider;
import service.dto.OperationResult;

/**
 * Emulator run-state operations: start, pause, reset, hard reset, hardware model selection, emulation
 * speed and sound muting.
 *
 * <p>Every emulator-touching method holds the {@code Spectrum} monitor while it runs, mirroring the
 * locking the MCP tools applied before this service layer existed. The synchronous {@link #reset()}
 * and {@link #setModel(MachineTypes)} operations also bump the shared {@link TapeAutoPlayCancellation}
 * counter under that lock, cancelling any pending tape auto-play bootstrap exactly as the MCP
 * {@code reset}/{@code setModel} tools did before the migration. {@link #requestReset()} is the
 * deferred, flag-based reset the GUI uses while emulation is (or is about to be) running.
 */
public class EmulatorLifecycleService {

    private final SpectrumAccess spectrumAccess;
    private final TapeAutoPlayCancellation cancellation;

    /** Creates the service bound to the lazily-resolved emulator and cancellation counter. */
    public EmulatorLifecycleService(ObjectProvider<Spectrum> spectrumProvider,
                                    TapeAutoPlayCancellation cancellation) {
        this.spectrumAccess = new SpectrumAccess(spectrumProvider);
        this.cancellation = Objects.requireNonNull(cancellation, "cancellation");
    }

    private EmulatorLifecycleService(Spectrum spectrum, TapeAutoPlayCancellation cancellation) {
        this.spectrumAccess = new SpectrumAccess(spectrum);
        this.cancellation = Objects.requireNonNull(cancellation, "cancellation");
    }

    /**
     * Creates a service bound to a fixed emulator instance, for callers that hold the {@code Spectrum}
     * directly instead of resolving it from the application context.
     */
    public static EmulatorLifecycleService forSpectrum(Spectrum spectrum,
                                                       TapeAutoPlayCancellation cancellation) {
        Objects.requireNonNull(spectrum, "spectrum");
        return new EmulatorLifecycleService(spectrum, cancellation);
    }

    /** Resumes emulation. */
    public void start() {
        Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            spectrum.startEmulation();
        }
    }

    /** Pauses emulation. */
    public void pause() {
        Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            spectrum.stopEmulation();
        }
    }

    /**
     * Performs a synchronous soft reset: cancels any pending tape bootstrap, stops emulation and
     * re-initializes the machine without running a frame. The machine stays paused.
     */
    public void reset() {
        Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            cancellation.bump();
            spectrum.stopEmulation();
            spectrum.resetImmediately();
        }
    }

    /**
     * Requests a deferred soft reset: marks the machine so the reset is applied at the start of the
     * next emulated frame, leaving emulation running. This is the flag-based {@code Spectrum.reset()}
     * the GUI uses; it does not cancel a pending tape bootstrap.
     */
    public void requestReset() {
        Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            spectrum.reset();
        }
    }

    /** Requests a hard reset, applied at the start of the next emulated frame. */
    public void hardReset() {
        Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            spectrum.hardReset();
        }
    }

    /**
     * Switches the hardware model, cancelling any pending tape bootstrap, resetting the machine and
     * resuming emulation when the model changes.
     *
     * @param model the requested hardware model
     * @return a successful result; no model change occurs when it is already active
     */
    public OperationResult setModel(MachineTypes model) {
        Objects.requireNonNull(model, "model");
        Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            if (spectrum.getSpectrumModel() == model) {
                return OperationResult.ok("Already model " + model.name());
            }
            cancellation.bump();
            spectrum.stopEmulation();
            spectrum.selectHardwareModel(model);
            spectrum.resetImmediately();
            spectrum.startEmulation();
            return OperationResult.ok("Switched to model " + model.name());
        }
    }

    /**
     * Selects the hardware model without resetting or resuming emulation. Callers that manage their own
     * pause/resume (the GUI model radios) compose this with {@link #requestReset()}.
     *
     * @param model the requested hardware model
     */
    public void selectModel(MachineTypes model) {
        Objects.requireNonNull(model, "model");
        Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            spectrum.selectHardwareModel(model);
        }
    }

    /** Returns the active hardware model. */
    public MachineTypes currentModel() {
        Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            return spectrum.getSpectrumModel();
        }
    }

    /** Returns whether emulation is currently paused. */
    public boolean isPaused() {
        return spectrumAccess.spectrum().isPaused();
    }

    /**
     * Changes the emulation speed. A speed above one frame disables sound, matching
     * {@code Spectrum.changeSpeed}.
     *
     * @param speed frames per second multiplier (1 for normal speed)
     */
    public void setSpeed(int speed) {
        Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            spectrum.changeSpeed(speed);
        }
    }

    /**
     * Mutes or unmutes the sound output.
     *
     * @param muted {@code true} to mute the sound
     */
    public void setMuted(boolean muted) {
        Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            spectrum.muteSound(muted);
        }
    }
}