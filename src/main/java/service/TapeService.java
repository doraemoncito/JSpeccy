package service;

import java.io.File;
import java.util.Locale;
import java.util.Objects;
import java.util.concurrent.TimeUnit;

import configuration.JSpeccySettings;
import lombok.extern.slf4j.Slf4j;
import machine.MachineTypes;
import machine.Spectrum;
import org.springframework.beans.factory.ObjectProvider;
import service.dto.OperationResult;
import service.dto.TapeLoadOptions;
import service.dto.TapeLoadResult;
import utilities.Tape;

/**
 * Tape deck and IF2 ROM cartridge operations shared by the GUI and the MCP tools.
 *
 * <p>Tape loading honours the configured {@code autoLoadTape} preference. The caller chooses the
 * auto-load flavour through {@link TapeLoadOptions}: the MCP {@code fastAutoLoad} variant gates
 * auto-load on the {@code .tap}/{@code .tzx} extension, resumes emulation when paused and schedules a
 * bounded background bootstrap that starts playback once the keyboard bootstrap has advanced far
 * enough, while the GUI variant only sets the emulator's {@code autoLoadTape} flag and lets its own
 * running emulation thread perform the bootstrap. The shared {@link TapeAutoPlayCancellation}
 * generation counter lets a later load, play, stop, eject, snapshot load, reset or model switch
 * cancel a pending bootstrap.
 *
 * <p>Whether the GUI records recent files or shows dialogs remains a caller concern.
 */
@Slf4j
public class TapeService {

    /** Upper bound on how long the bootstrap waiter keeps polling for a loadable program. */
    private static final long AUTO_PLAY_DEADLINE_NANOS = TimeUnit.SECONDS.toNanos(30);

    /**
     * Name of the daemon thread that waits for the keyboard bootstrap before starting playback. Only
     * the MCP {@code fastAutoLoad} path starts this thread. The name is pinned because the MCP tool
     * test suite observes bootstrap polling through it, so it must not change.
     */
    private static final String AUTO_PLAY_THREAD_NAME = "SpectrumMcpTapeAutoPlay";

    private final SpectrumAccess spectrumAccess;
    private final SettingsAccess settingsAccess;
    private final TapeAutoPlayCancellation cancellation;

    /** Creates the service bound to the lazily-resolved emulator, settings and cancellation counter. */
    public TapeService(ObjectProvider<Spectrum> spectrumProvider,
                       ObjectProvider<JSpeccySettings> settingsProvider,
                       TapeAutoPlayCancellation cancellation) {
        this.spectrumAccess = new SpectrumAccess(spectrumProvider);
        this.settingsAccess = new SettingsAccess(settingsProvider);
        this.cancellation = Objects.requireNonNull(cancellation, "cancellation");
    }

    private TapeService(Spectrum spectrum, JSpeccySettings settings, TapeAutoPlayCancellation cancellation) {
        this.spectrumAccess = new SpectrumAccess(spectrum);
        this.settingsAccess = new SettingsAccess(settings);
        this.cancellation = Objects.requireNonNull(cancellation, "cancellation");
    }

    /**
     * Creates a service bound to fixed emulator and settings instances, for callers that hold them
     * directly instead of resolving them from the application context.
     */
    public static TapeService forSpectrum(Spectrum spectrum, JSpeccySettings settings,
                                          TapeAutoPlayCancellation cancellation) {
        Objects.requireNonNull(spectrum, "spectrum");
        return new TapeService(spectrum, settings, cancellation);
    }

    /**
     * Inserts a tape image with the {@linkplain TapeLoadOptions#forMcp() MCP} auto-load flavour.
     *
     * @param file  the tape file ({@code .tap}, {@code .tzx}, ...)
     * @param model model to select before loading, or {@code null} to keep the current one
     * @return the typed load outcome
     */
    public TapeLoadResult loadTape(File file, MachineTypes model) {
        return loadTape(file, model, TapeLoadOptions.forMcp());
    }

    /**
     * Inserts a tape image, optionally switching the hardware model first, and applies the auto-load
     * behaviour described by {@code options}.
     *
     * @param file    the tape file ({@code .tap}, {@code .tzx}, ...)
     * @param model   model to select before loading, or {@code null} to keep the current one
     * @param options caller-controlled auto-load variations
     * @return the typed load outcome
     */
    public TapeLoadResult loadTape(File file, MachineTypes model, TapeLoadOptions options) {
        Objects.requireNonNull(file, "file");
        Objects.requireNonNull(options, "options");
        if (!file.exists()) {
            return TapeLoadResult.fail(file.getPath(), "File not found: " + file.getPath());
        }
        final JSpeccySettings settings = settingsAccess.settings();
        final Spectrum spectrum = spectrumAccess.spectrum();
        final Tape tape = spectrum.getTape();
        synchronized (spectrum) {
            if (model != null && model != spectrum.getSpectrumModel()) {
                spectrum.stopEmulation();
                spectrum.selectHardwareModel(model);
                spectrum.resetImmediately();
                spectrum.startEmulation();
            }
            long generation = cancellation.bump();
            spectrum.cancelAutoLoadTape();
            if (tape.isTapePlaying()) {
                tape.stop();
            }
            tape.eject();
            if (!tape.insert(file)) {
                return TapeLoadResult.fail(file.getPath(), "Failed to insert tape");
            }
            log.info("Loaded tape: {}", file.getPath());
            if (options.fastAutoLoad()) {
                String extension = file.getName().toLowerCase(Locale.ROOT);
                if (settings.getTapeSettings().isAutoLoadTape()
                        && (extension.endsWith(".tap") || extension.endsWith(".tzx"))) {
                    int initialBlock = tape.getSelectedBlock();
                    spectrum.autoLoadTape();
                    if (spectrum.isPaused()) {
                        spectrum.startEmulation();
                    }
                    startPlaybackAfterBootstrap(file, tape, initialBlock, generation);
                    return TapeLoadResult.fast(file.getPath());
                }
                return TapeLoadResult.ok(file.getPath());
            }
            if (settings.getTapeSettings().isAutoLoadTape()) {
                spectrum.autoLoadTape();
            }
            return TapeLoadResult.ok(file.getPath());
        }
    }

    /**
     * Starts playing the loaded tape, resuming emulation if it was paused.
     *
     * @return the typed outcome
     */
    public OperationResult playTape() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        final Tape tape = spectrum.getTape();
        synchronized (spectrum) {
            cancellation.bump();
            if (!tape.isTapeReady()) {
                return OperationResult.fail("No tape loaded or tape already playing");
            }
            if (tape.isAtEnd()) {
                return OperationResult.fail("Tape is at the end; reload it to rewind");
            }
            if (!tape.play(true)) {
                return OperationResult.fail("Failed to play tape");
            }
            if (spectrum.isPaused()) {
                spectrum.startEmulation();
            }
            return OperationResult.ok("Tape playback started");
        }
    }

    /**
     * Stops tape playback and cancels any pending bootstrap.
     *
     * @return the typed outcome
     */
    public OperationResult stopTape() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            cancellation.bump();
            spectrum.cancelAutoLoadTape();
            spectrum.getTape().stop();
            return OperationResult.ok("Tape playback stopped");
        }
    }

    /**
     * Ejects the loaded tape.
     *
     * @return {@code true} when a stopped tape was ejected
     */
    public boolean ejectTape() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            cancellation.bump();
            return spectrum.getTape().eject();
        }
    }

    /**
     * Inserts an IF2 ROM cartridge.
     *
     * @param file the ROM file
     * @return {@code true} when the cartridge was inserted
     */
    public boolean insertRom(File file) {
        Objects.requireNonNull(file, "file");
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            boolean inserted = spectrum.insertIF2Rom(file);
            if (inserted) {
                log.info("Inserted IF2 ROM: {}", file.getPath());
            }
            return inserted;
        }
    }

    /** Ejects the IF2 ROM cartridge, if any. */
    public void ejectRom() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            spectrum.ejectIF2Rom();
        }
    }

    /** Returns whether an IF2 ROM cartridge is currently inserted. */
    public boolean isRomInserted() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            return spectrum.isIF2RomInserted();
        }
    }

    /**
     * Polls, under the emulator lock, until the bootstrapped program is far enough along to play the
     * tape, then starts playback. Aborts as soon as a newer load, a different tape, or manual playback
     * supersedes this request.
     */
    private void startPlaybackAfterBootstrap(File file, Tape tape, int initialBlock, long generation) {
        Thread autoPlayThread = new Thread(() -> {
            long deadline = System.nanoTime() + AUTO_PLAY_DEADLINE_NANOS;
            while (System.nanoTime() < deadline) {
                final Spectrum spectrum = spectrumAccess.spectrum();
                synchronized (spectrum) {
                    if (!cancellation.isCurrent(generation)
                            || spectrum.getTape() != tape
                            || !file.equals(tape.getTapeFilename())
                            || tape.isTapePlaying()) {
                        return;
                    }
                    int pc = spectrum.getZ80().getRegPC();
                    boolean waitingForTape = pc >= 0x05e0 && pc <= 0x0605
                            && spectrum.getMemory().isSpectrumRom();
                    if (!spectrum.isPaused()
                            && tape.getSelectedBlock() > initialBlock
                            && (pc >= 0x4000 || waitingForTape)) {
                        tape.play(true);
                        return;
                    }
                }
                try {
                    Thread.sleep(10);
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                    return;
                }
            }
        }, AUTO_PLAY_THREAD_NAME);
        autoPlayThread.setDaemon(true);
        autoPlayThread.start();
    }
}