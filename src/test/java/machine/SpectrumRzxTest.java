package machine;

import configuration.JSpeccySettings;
import mcp.JSpeccyMcpConfiguration;
import org.junit.jupiter.api.Test;
import z80core.Z80;

import java.awt.image.BufferedImage;
import java.util.Arrays;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class SpectrumRzxTest {

    @Test
    void boundedExecutionCountsOpcodeAndPrefixFetches() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.getClock().reset();
        spectrum.getZ80().reset();
        spectrum.getMemory().writeByte(0x8000, (byte) 0xdd);
        spectrum.getMemory().writeByte(0x8001, (byte) 0x21);
        spectrum.getMemory().writeByte(0x8002, (byte) 0x34);
        spectrum.getMemory().writeByte(0x8003, (byte) 0x12);
        Z80 cpu = spectrum.getZ80();
        cpu.setRegPC(0x8000);

        cpu.executeFetches(1, null);

        assertEquals(2, cpu.getOpcodeFetchCount(), "the prefixed instruction finishes past the frame boundary");
        assertEquals(0x1234, cpu.getRegIX());
        assertEquals(0x8004, cpu.getRegPC());
    }

    @Test
    void capturesAndNavigatesRollingTimeMachineHistory() {
        JSpeccySettings settings = new JSpeccyMcpConfiguration().mcpSettings();
        Spectrum spectrum = new Spectrum(settings);
        spectrum.selectHardwareModel(MachineTypes.SPECTRUM48K);
        spectrum.setSpectrumState(spectrum.getSpectrumState());
        spectrum.getMemory().writeByte(0x8000, (byte) 0x3c);
        spectrum.getMemory().writeByte(0x8001, (byte) 0xc3);
        spectrum.getMemory().writeByte(0x8002, (byte) 0x00);
        spectrum.getMemory().writeByte(0x8003, (byte) 0x80);
        spectrum.getMemory().writeByte(0x4000, (byte) 0x00);
        spectrum.getMemory().writeByte(0x5800, (byte) 0x07);
        spectrum.getZ80().setRegPC(0x8000);

        for (int frame = 0; frame < 50; frame++) {
            spectrum.generateFrame();
        }
        spectrum.drawFrame();
        int[] earlierScreen = screenPixels(spectrum);

        spectrum.getMemory().writeByte(0x4000, (byte) 0xff);
        spectrum.redrawScreenMemory();
        int[] laterScreen = screenPixels(spectrum);
        assertFalse(Arrays.equals(earlierScreen, laterScreen),
                "screen memory changes must be visible before navigation");

        for (int frame = 50; frame < 55; frame++) {
            spectrum.generateFrame();
        }

        int latestAccumulator = spectrum.getZ80().getRegA();
        assertEquals(55, spectrum.getTimeMachineRecording().frames().size());
        assertTrue(spectrum.canStepBackwardTimeMachine());
        assertTrue(spectrum.stepBackwardTimeMachine());
        int earlierAccumulator = spectrum.getZ80().getRegA();
        assertTrue(earlierAccumulator != latestAccumulator,
                "backward navigation must restore an earlier CPU state");
        assertArrayEquals(earlierScreen, screenPixels(spectrum),
                "backward navigation must redraw the earlier screen memory");
        assertTrue(spectrum.canStepForwardTimeMachine());
        assertTrue(spectrum.stepForwardTimeMachine());
        assertEquals(latestAccumulator, spectrum.getZ80().getRegA(),
                "forward navigation must restore the saved later CPU state");
        assertArrayEquals(laterScreen, screenPixels(spectrum),
                "forward navigation must redraw the later screen memory");
        assertTrue(spectrum.getClock().getTstates() < 1_000,
                "forward navigation must restore the clock after the frame boundary");
    }

    private static int[] screenPixels(Spectrum spectrum) {
        BufferedImage image = spectrum.getTvImage();
        return image.getRGB(0, 0, image.getWidth(), image.getHeight(), null, 0, image.getWidth());
    }
}