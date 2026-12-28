package mcp;

import machine.Spectrum;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertTrue;

class JSpeccyMcpConfigurationTest {

    @Test
    @DisplayName("MCP settings enable instant tape loading")
    void mcpSettingsEnableInstantTapeLoading() {
        var tapeSettings = new JSpeccyMcpConfiguration().mcpSettings().getTapeSettings();

        assertTrue(tapeSettings.isEnableLoadTraps());
        assertTrue(tapeSettings.isFlashLoad());
        assertTrue(tapeSettings.isAutoLoadTape());
        assertTrue(tapeSettings.isAccelerateLoading());
    }

    @Test
    @DisplayName("MCP spectrum activates the fast load breakpoint")
    void mcpSpectrumActivatesTheFastLoadBreakpoint() {
        var configuration = new JSpeccyMcpConfiguration();
        Spectrum spectrum = configuration.mcpSpectrum(configuration.mcpSettings());
        try {
            assertTrue(spectrum.getZ80().isBreakpoint(0x0556));
        } finally {
            spectrum.stopEmulation();
        }
    }
}