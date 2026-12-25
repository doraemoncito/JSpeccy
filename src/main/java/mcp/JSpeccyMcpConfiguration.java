package mcp;

import configuration.JSpeccySettings;
import configuration.ObjectFactory;
import configuration.MemoryType;
import lombok.extern.slf4j.Slf4j;
import machine.MachineTypes;
import machine.Spectrum;
import service.DebugService;
import service.EmulatorLifecycleService;
import service.EmulatorStateService;
import service.SnapshotService;
import service.TapeAutoPlayCancellation;
import service.TapeService;
import utilities.Tape;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;

/**
 * Spring configuration for headless MCP mode.
 * This configuration is only active when the "mcp" Spring profile is enabled.
 */
@Configuration
@Profile("mcp")
@Slf4j
public class JSpeccyMcpConfiguration {

    /**
     * Creates JSpeccySettings with default values for headless MCP mode.
     * Uses the JAXB-generated ObjectFactory to construct settings with XSD defaults.
     * ROMs directory is resolved from the classpath (bundled ROMs).
     *
     * @return JSpeccySettings populated with default configuration
     */
    @Bean
    public JSpeccySettings mcpSettings() {
        ObjectFactory factory = new ObjectFactory();

        JSpeccySettings settings = factory.createJSpeccySettings();
        settings.setSpectrumSettings(factory.createSpectrumType());

        // Memory settings need the ROMs directory and all ROM filenames set explicitly
        // ObjectFactory creates null String fields (only primitives get XSD defaults)
        // Set ROM filenames to match XSD defaults and bundled ROMs in src/main/resources/roms/
        MemoryType memorySettings = factory.createMemoryType();
        memorySettings.setRomsDirectory("roms");
        memorySettings.setRom48K("spectrum.rom");
        memorySettings.setRom128K0("128-0.rom");
        memorySettings.setRom128K1("128-1.rom");
        memorySettings.setRomPlus20("plus2-0.rom");
        memorySettings.setRomPlus21("plus2-1.rom");
        memorySettings.setRomPlus2A0("plus2a-0.rom");
        memorySettings.setRomPlus2A1("plus2a-1.rom");
        memorySettings.setRomPlus2A2("plus2a-2.rom");
        memorySettings.setRomPlus2A3("plus2a-3.rom");
        memorySettings.setRomPlus30("plus3-0.rom");
        memorySettings.setRomPlus31("plus3-1.rom");
        memorySettings.setRomPlus32("plus3-2.rom");
        memorySettings.setRomPlus33("plus3-3.rom");
        memorySettings.setRomMF1("mf1.rom");
        memorySettings.setRomMF128("mf128.rom");
        memorySettings.setRomMFPlus3("mfplus3.rom");
        memorySettings.setRomIF1("if1.rom");
        settings.setMemorySettings(memorySettings);

        var tapeSettings = factory.createTapeSettingsType();
        tapeSettings.setAccelerateLoading(true);
        tapeSettings.setEnableLoadTraps(true);
        tapeSettings.setFlashLoad(true);
        tapeSettings.setAutoLoadTape(true);
        settings.setTapeSettings(tapeSettings);
        settings.setKeyboardJoystickSettings(factory.createKeyboardJoystickType());
        settings.setAY8912Settings(factory.createAY8912Type());
        settings.setInterface1Settings(factory.createInterface1Type());
        settings.setEmulatorSettings(factory.createEmulatorSettingsType());

        log.info("MCP settings initialized with default values, ROMs directory: {}", memorySettings.getRomsDirectory());
        return settings;
    }

    /**
     * Creates a headless Spectrum instance for MCP mode.
     * The emulator has no display component in MCP mode.
     *
     * @param settings the JSpeccySettings bean
     * @return a Spectrum instance ready for headless emulation
     */
    @Bean
    public Spectrum mcpSpectrum(JSpeccySettings settings) {
        log.info("Creating headless Spectrum instance for MCP mode");
        Spectrum spectrum = new Spectrum(settings);
        // Spectrum constructor does not initialize hardware model or Tape —
        // the GUI does this via JSpeccy.init(). For headless mode we must
        // explicitly set up the model, tape, and reset the emulator.
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        Tape tape = new Tape(settings.getTapeSettings());
        spectrum.setTape(tape);
        spectrum.loadConfigVars();
        spectrum.resetImmediately();
        spectrum.muteSound(true);
        // MCP owns process lifetime through its stdin session, so emulation must not keep shutdown alive.
        Thread emulatorThread = new Thread(spectrum, "SpectrumMcpThread");
        emulatorThread.setDaemon(true);
        emulatorThread.start();
        return spectrum;
    }

    /** Creates the MCP tool service that exposes emulator operations to the protocol command. */
    @Bean
    public JSpeccyMcpTools mcpTools(Spectrum spectrum,
                                    SnapshotService snapshotService,
                                    TapeService tapeService,
                                    EmulatorLifecycleService lifecycle,
                                    TapeAutoPlayCancellation cancellation,
                                    EmulatorStateService state,
                                    DebugService debug) {
        return new JSpeccyMcpTools(spectrum, snapshotService, tapeService, lifecycle, cancellation,
                state, debug);
    }

    /** Creates the command that registers MCP tools and serves requests over standard input/output. */
    @Bean
    public jspeccy.JSpeccyMcpCommand mcpCommand(Spectrum spectrum, JSpeccyMcpTools tools) {
        return new jspeccy.JSpeccyMcpCommand(spectrum, tools);
    }
}
