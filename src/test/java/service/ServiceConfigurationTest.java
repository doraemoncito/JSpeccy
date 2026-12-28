package service;

import configuration.JSpeccySettings;
import machine.MachineTypes;
import machine.Spectrum;
import mcp.JSpeccyMcpConfiguration;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.springframework.beans.factory.config.ConfigurableListableBeanFactory;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import service.dto.SnapshotLoadResult;
import snapshots.SnapshotSNA;
import utilities.Tape;

import java.io.File;
import java.nio.file.Path;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * Verifies the wiring contract of {@link ServiceConfiguration}: the service beans must be creatable
 * in a context that has no {@link Spectrum} bean (the GUI profile builds its emulator at runtime in
 * {@code JSpeccy.initEmulator()}), while still resolving the domain services once one exists.
 */
class ServiceConfigurationTest {

    @Test
    @DisplayName("Context refreshes without emulator bean")
    void contextRefreshesWithoutEmulatorBean() {
        try (AnnotationConfigApplicationContext context = new AnnotationConfigApplicationContext()) {
            context.register(ServiceConfiguration.class);
            context.refresh();

            EmulatorService facade = context.getBean(EmulatorService.class);
            assertNotNull(facade.lifecycle());
            assertNotNull(facade.snapshots());
            assertNotNull(facade.tapes());
            assertNotNull(facade.state());
            assertNotNull(facade.debug());

            // Operations fail cleanly instead of at context startup while no emulator exists.
            assertThrows(IllegalStateException.class, facade.state()::getStatus);
            assertThrows(IllegalStateException.class, facade.tapes()::ejectTape);
        }
    }

    /**
     * Mirrors what {@code JSpeccy.initEmulator()} does at GUI startup: register the runtime-built
     * emulator as a singleton on the bean factory after the context refreshed, then verify the
     * snapshot service resolves it through its {@code ObjectProvider}.
     */
    @Test
    @DisplayName("Gui style runtime singleton registration is resolved by services")
    void guiStyleRuntimeSingletonRegistrationIsResolvedByServices(@TempDir Path directory) throws Exception {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        spectrum.loadConfigVars();
        spectrum.resetImmediately();
        spectrum.muteSound(true);
        try (AnnotationConfigApplicationContext context = new AnnotationConfigApplicationContext()) {
            context.register(ServiceConfiguration.class);
            context.refresh();

            ConfigurableListableBeanFactory beanFactory =
                    (ConfigurableListableBeanFactory) context.getAutowireCapableBeanFactory();
            beanFactory.registerSingleton("spectrum", spectrum);

            File snapshot = directory.resolve("runtime.sna").toFile();
            new SnapshotSNA().save(snapshot, spectrum.getSpectrumState());

            SnapshotLoadResult result = context.getBean(SnapshotService.class).load(snapshot);

            assertTrue(result.success(), result.error());
        } finally {
            spectrum.stopEmulation();
        }
    }

    @Test
    @DisplayName("Facade exposes registered domain services")
    void facadeExposesRegisteredDomainServices() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        try (AnnotationConfigApplicationContext context = new AnnotationConfigApplicationContext()) {
            context.registerBean(Spectrum.class, () -> spectrum);
            context.registerBean(JSpeccySettings.class, () -> settings);
            context.register(ServiceConfiguration.class);
            context.refresh();

            EmulatorService facade = context.getBean(EmulatorService.class);
            assertSame(context.getBean(EmulatorLifecycleService.class), facade.lifecycle());
            assertSame(context.getBean(SnapshotService.class), facade.snapshots());
            assertSame(context.getBean(TapeService.class), facade.tapes());
            assertSame(context.getBean(EmulatorStateService.class), facade.state());
            assertSame(context.getBean(DebugService.class), facade.debug());
        } finally {
            spectrum.stopEmulation();
        }
    }
}