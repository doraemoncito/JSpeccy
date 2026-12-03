package machine;

import configuration.JSpeccySettings;
import mcp.JSpeccyMcpConfiguration;
import org.junit.jupiter.api.Test;
import snapshots.SpectrumState;
import utilities.Tape;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

/** Regression coverage for restoring CPU state without applying a deferred startup reset. */
class SpectrumSnapshotRestoreTest {

    /** Uses a HALT opcode at the restored program counter to detect an unexpected reset. */
    @Test
    void restoredSnapshotIsNotResetOnItsFirstFrame() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        spectrum.reset();

        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegPC(0x8000);
        state.getZ80State().setIFF1(false);
        state.getZ80State().setIFF2(false);
        state.getZ80State().setHalted(false);
        // Place HALT in RAM so executing the first restored frame proves PC was preserved.
        byte[] ramPage = state.getMemoryState().getPageRam(2);
        assertNotNull(ramPage);
        ramPage[0] = 0x76;

        spectrum.setSpectrumState(state);
        spectrum.generateFrame();

        assertTrue(spectrum.getZ80().getZ80State().isHalted(),
                "the first restored frame should execute the HALT instruction at 0x8000");
    }
}