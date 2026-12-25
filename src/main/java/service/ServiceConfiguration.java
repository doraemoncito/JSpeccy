package service;

import configuration.JSpeccySettings;
import machine.Spectrum;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * Registers the shared emulator service layer for both runtimes.
 *
 * <p>This configuration is profile-agnostic so the GUI and the MCP contexts expose the same beans.
 * The services resolve the {@link Spectrum} through an {@link ObjectProvider} instead of a direct
 * dependency: the MCP profile creates its emulator as a bean, but the GUI builds its {@code Spectrum}
 * at runtime inside {@code JSpeccy.initEmulator()}. Deferring resolution keeps both contexts startable
 * (and the beans creatable) before any emulator exists, while still giving every operation the same
 * {@code synchronized (spectrum)} locking the MCP tools used previously.
 *
 * <p>{@link TapeService} additionally resolves {@link JSpeccySettings} lazily for the same reason:
 * settings are a bean only in the MCP profile today, and the GUI loads them from disk itself.
 */
@Configuration
public class ServiceConfiguration {

    /**
     * Shared generation counter used to cancel a pending tape auto-play bootstrap. One instance is
     * shared by {@link TapeService} (which owns the bootstrap waiter), {@link EmulatorLifecycleService}
     * (whose synchronous reset/model switch supersede it) and the MCP tools (whose snapshot-load cancel
     * hook bumps it), so a single counter governs cancellation across workflows.
     */
    @Bean
    public TapeAutoPlayCancellation tapeAutoPlayCancellation() {
        return new TapeAutoPlayCancellation();
    }

    /** Run-state operations: start, pause, reset, hard reset, model, speed and sound. */
    @Bean
    public EmulatorLifecycleService emulatorLifecycleService(ObjectProvider<Spectrum> spectrum,
                                                             TapeAutoPlayCancellation cancellation) {
        return new EmulatorLifecycleService(spectrum, cancellation);
    }

    /** Snapshot load/save operations. */
    @Bean
    public SnapshotService snapshotService(ObjectProvider<Spectrum> spectrum) {
        return new SnapshotService(spectrum);
    }

    /** Tape deck and ROM cartridge operations. */
    @Bean
    public TapeService tapeService(ObjectProvider<Spectrum> spectrum,
                                   ObjectProvider<JSpeccySettings> settings,
                                   TapeAutoPlayCancellation cancellation) {
        return new TapeService(spectrum, settings, cancellation);
    }

    /** CPU state, memory and status operations. */
    @Bean
    public EmulatorStateService emulatorStateService(ObjectProvider<Spectrum> spectrum) {
        return new EmulatorStateService(spectrum);
    }

    /** Breakpoint and trace operations. */
    @Bean
    public DebugService debugService(ObjectProvider<Spectrum> spectrum) {
        return new DebugService(spectrum);
    }

    /** Thin facade composing the five domain services into a single injectable bean. */
    @Bean
    public EmulatorService emulatorService(EmulatorLifecycleService lifecycle,
                                            SnapshotService snapshots,
                                            TapeService tapes,
                                            EmulatorStateService state,
                                            DebugService debug) {
        return new EmulatorService(lifecycle, snapshots, tapes, state, debug);
    }
}
