package machine;

import configuration.JSpeccySettings;
import mcp.JSpeccyMcpConfiguration;
import mcp.JSpeccyMcpTools;
import org.junit.jupiter.api.Test;
import snapshots.SpectrumState;
import utilities.Tape;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.assertEquals;

/** Regression coverage for restoring CPU state without applying a deferred startup reset. */
class SpectrumSnapshotRestoreTest {

    @Test
    void boundedTracesReportDroppedEventsAndResetCounters() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        spectrum.startMemoryReadTrace(0x8000, 1);
        for (int i = 0; i < 16387; i++) {
            spectrum.peek8(0x8000);
        }
        assertEquals(16384, spectrum.stopMemoryReadTrace().size());
        assertEquals(3, spectrum.getMemoryReadTraceDropped());

        spectrum.getClock().restore(0, 0);
        spectrum.getMemory().writeByte(0x4000, (byte) 1);
        spectrum.startMemoryWriteTrace(0x4000, 1);
        spectrum.startScreenWriteTrace();
        for (int i = 0; i < 16387; i++) {
            if (i % 2048 == 0) spectrum.getClock().restore(0, 0);
            spectrum.poke8(0x4000, i & 1);
        }
        assertEquals(16384, spectrum.stopMemoryWriteTrace().size());
        assertEquals(3, spectrum.getMemoryWriteTraceDropped());
        assertEquals(16384, spectrum.stopScreenWriteTrace().size());
        assertEquals(3, spectrum.getScreenWriteTraceDropped());
        spectrum.startMemoryReadTrace(0x8000, 1);
        spectrum.startMemoryWriteTrace(0x4000, 1);
        spectrum.startScreenWriteTrace();
        assertEquals(0, spectrum.getMemoryReadTraceDropped());
        assertEquals(0, spectrum.getMemoryWriteTraceDropped());
        assertEquals(0, spectrum.getScreenWriteTraceDropped());
        spectrum.stopMemoryReadTrace();
        spectrum.stopMemoryWriteTrace();
        spectrum.stopScreenWriteTrace();
    }

    @Test
    void subroutineTemporarilySuspendsAndPreservesBreakpoints() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegPC(0x8000);
        state.getZ80State().setRegSP(0x7f00);
        state.getZ80State().setIFF1(false);
        state.getZ80State().setIFF2(false);
        state.getMemoryState().getPageRam(2)[0] = 0x00;
        state.getMemoryState().getPageRam(2)[1] = (byte) 0xc9;
        spectrum.setSpectrumState(state);
        spectrum.setMcpBreakpoint(0x8001);

        int[] timeouts = {0};
        ClockTimeoutListener listener = () -> timeouts[0]++;
        spectrum.getClock().addClockTimeoutListener(listener);
        spectrum.getClock().setTimeout(100);
        try {
            String result = new JSpeccyMcpTools(spectrum, settings).invokeSubroutine(
                    "0x8000", "", "", "", "", "", "", "", "", "20", "", "");
            assertTrue(result.contains("\"returned\": true"), result);
            assertEquals(0, timeouts[0]);
            assertEquals(100, spectrum.getClock().getTimeout());
            spectrum.getClock().addTstates(99);
            assertEquals(0, timeouts[0]);
            spectrum.getClock().addTstates(1);
            assertEquals(1, timeouts[0]);
        } finally {
            spectrum.getClock().removeClockTimeoutListener(listener);
        }
        assertEquals(0x8001, spectrum.getZ80().getExecutionBreakpoint());
        spectrum.generateFrame();
        assertEquals(0x8001, spectrum.getZ80().getRegPC());
        assertEquals(0x8001, spectrum.getMcpBreakpointHit().address());
    }

    @Test
    void breakpointStopsBeforeInstructionAndResumesSameFrame() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setTape(new Tape(settings.getTapeSettings()));
        SpectrumState state = spectrum.getSpectrumState();
        state.getZ80State().setRegPC(0x8000);
        state.getZ80State().setIFF1(false);
        state.getZ80State().setIFF2(false);
        state.getZ80State().setHalted(false);
        byte[] ram = state.getMemoryState().getPageRam(2);
        ram[0] = 0x3e; // LD A,42
        ram[1] = 0x42;
        ram[2] = 0x32; // LD (9000),A
        ram[3] = 0x00;
        ram[4] = (byte) 0x90;
        ram[5] = (byte) 0xc3; // JP 8002
        ram[6] = 0x02;
        ram[7] = (byte) 0x80;
        ram[0x1000] = 0;
        spectrum.setSpectrumState(state);

        spectrum.getZ80().setBreakpoint(0x0008, true);
        spectrum.setMcpBreakpoint(0x0008);
        spectrum.clearMcpBreakpoint(0x0008);
        assertTrue(spectrum.getZ80().isBreakpoint(0x0008), "firmware breakpoint must remain armed");
        spectrum.setMcpBreakpoint(0x8002);
        spectrum.generateFrame();

        assertEquals(0x8002, spectrum.getZ80().getRegPC());
        assertEquals(0x42, spectrum.getZ80().getRegA());
        assertEquals(0, spectrum.getMemory().readByte(0x9000));
        assertEquals(0, spectrum.getClock().getFrames());
        assertTrue(spectrum.getClock().getTstates() > 0);
        assertEquals(0x8002, spectrum.getMcpBreakpointHit().cpuState().getRegPC());
        assertEquals(0x32, spectrum.getMcpBreakpointHit().opcode());

        spectrum.generateFrame();
        assertEquals(0x42, spectrum.getMemory().readByte(0x9000) & 0xff);
        assertEquals(1, spectrum.getClock().getFrames());
    }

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