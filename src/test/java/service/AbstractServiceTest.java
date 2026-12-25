package service;

import configuration.JSpeccySettings;
import machine.Keyboard.JoystickModel;
import machine.MachineTypes;
import machine.Spectrum;
import mcp.JSpeccyMcpConfiguration;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import utilities.Tape;

/**
 * Base fixture for headless service tests.
 *
 * <p>Builds a real {@link Spectrum} the same way the MCP profile does (48K, muted, tape attached) but
 * without starting the emulation thread, then exposes it through a Spring context so the services can
 * resolve it via {@link ObjectProvider} exactly as they do in production.
 */
abstract class AbstractServiceTest {

    protected AnnotationConfigApplicationContext context;
    protected Spectrum spectrum;
    protected JSpeccySettings settings;
    protected ObjectProvider<Spectrum> spectrumProvider;
    protected ObjectProvider<JSpeccySettings> settingsProvider;
    protected TapeAutoPlayCancellation cancellation;

    @BeforeEach
    void createHeadlessEmulator() {
        settings = new JSpeccyMcpConfiguration().mcpSettings();
        cancellation = new TapeAutoPlayCancellation();
        spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        // The GUI always selects a joystick at init; SZX snapshots capture it in the state.
        spectrum.setJoystick(JoystickModel.NONE);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        spectrum.loadConfigVars();
        spectrum.resetImmediately();
        spectrum.muteSound(true);

        context = new AnnotationConfigApplicationContext();
        context.registerBean(Spectrum.class, () -> spectrum);
        context.registerBean(JSpeccySettings.class, () -> settings);
        context.refresh();
        spectrumProvider = context.getBeanProvider(Spectrum.class);
        settingsProvider = context.getBeanProvider(JSpeccySettings.class);
    }

    @AfterEach
    void stopEmulator() {
        spectrum.stopEmulation();
        context.close();
    }
}
