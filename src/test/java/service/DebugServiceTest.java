package service;

import java.util.List;

import machine.Memory;
import machine.Spectrum;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import service.dto.SubroutineCall;
import service.dto.SubroutineResult;
import z80core.Z80;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.anyInt;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

class DebugServiceTest extends AbstractServiceTest {

    private DebugService createService() {
        return new DebugService(spectrumProvider);
    }

    @Test
    @DisplayName("Invoke subroutine runs program and captures writes")
    void invokeSubroutineRunsProgramAndCapturesWrites() {
        DebugService service = createService();
        // LD A,$2A ; LD ($8100),A ; RET — three instructions, well under one frame.
        writeProgram(0x8000, 0x3E, 0x2A, 0x32, 0x00, 0x81, 0xC9);
        int savedSp = spectrum.getZ80().getRegSP();
        int savedPc = spectrum.getZ80().getRegPC();
        byte stackByteBefore = spectrum.getMemory().readByte(0x9000);

        SubroutineResult result = service.invokeSubroutine(
                new SubroutineCall(0x8000, 100, 0x8100, 16,
                        null, null, null, null, null, null, 0x9000, List.of(0x1234)));

        assertTrue(result.success(), result.error());
        assertTrue(result.returned());
        assertEquals(3, result.instructions());
        assertEquals(0, result.frames());
        assertEquals(0x8000, result.address());
        assertTrue(result.memoryReads().isEmpty());
        assertEquals(1, result.memoryWrites().size());
        Spectrum.MemoryWriteTraceEntry write = result.memoryWrites().get(0);
        assertEquals(0x8100, write.address());
        assertEquals(0x2A, write.value());
        assertTrue(write.programCounter() >= 0x8002 && write.programCounter() <= 0x8004,
                "unexpected write pc 0x" + Integer.toHexString(write.programCounter()));

        // The program write survives; the temporary stack region is restored.
        assertEquals(0x2A, spectrum.getMemory().readByte(0x8100));
        assertEquals(stackByteBefore, spectrum.getMemory().readByte(0x9000));
        // Full CPU state is restored after the call.
        assertEquals(savedSp, spectrum.getZ80().getRegSP());
        assertEquals(savedPc, spectrum.getZ80().getRegPC());
        assertTrue(spectrum.isPaused());
    }

    @Test
    @DisplayName("Invoke subroutine rejects running machine")
    void invokeSubroutineRejectsRunningMachine() {
        Spectrum mockSpectrum = mock(Spectrum.class);
        when(mockSpectrum.isPaused()).thenReturn(false);

        SubroutineResult result = DebugService.forSpectrum(mockSpectrum).invokeSubroutine(
                new SubroutineCall(0x8000, 10, 0x8100, 16,
                        null, null, null, null, null, null, 0x9000, List.of()));

        assertFalse(result.success());
        assertEquals("pause emulation before invoking a routine", result.error());
        verify(mockSpectrum, never()).startMemoryWriteTrace(anyInt(), anyInt());
    }

    @Test
    @DisplayName("Invoke subroutine rejects stack near rom")
    void invokeSubroutineRejectsStackNearRom() {
        DebugService service = createService();

        SubroutineResult low = service.invokeSubroutine(
                new SubroutineCall(0x8000, 10, 0x8100, 16,
                        null, null, null, null, null, null, 0x4000, List.of()));
        SubroutineResult high = service.invokeSubroutine(
                new SubroutineCall(0x8000, 10, 0x8100, 16,
                        null, null, null, null, null, null, 0xFFC0, List.of()));

        assertFalse(low.success());
        assertEquals("current stack is too close to ROM for a safe subroutine call", low.error());
        assertFalse(high.success());
        assertEquals("current stack is too close to ROM for a safe subroutine call", high.error());
    }

    @Test
    @DisplayName("Invoke subroutine rejects unwritable stack")
    void invokeSubroutineRejectsUnwritableStack() {
        Spectrum mockSpectrum = mock(Spectrum.class);
        Z80 mockZ80 = mock(Z80.class);
        Memory mockMemory = mock(Memory.class);
        when(mockSpectrum.isPaused()).thenReturn(true);
        when(mockSpectrum.getZ80()).thenReturn(mockZ80);
        when(mockSpectrum.getMemory()).thenReturn(mockMemory);
        when(mockMemory.captureWritableRange(anyInt(), anyInt())).thenReturn(null);

        SubroutineResult result = DebugService.forSpectrum(mockSpectrum).invokeSubroutine(
                new SubroutineCall(0x8000, 10, 0x8100, 16,
                        null, null, null, null, null, null, 0x9000, List.of()));

        assertFalse(result.success());
        assertEquals("subroutine stack must be writable", result.error());
    }

    /** Writes raw program bytes into writable RAM at the given address. */
    private void writeProgram(int address, int... bytes) {
        for (int offset = 0; offset < bytes.length; offset++) {
            spectrum.getMemory().writeByte(address + offset, (byte) bytes[offset]);
        }
    }

    @Test
    @DisplayName("Breakpoint arms and disarms without hits")
    void breakpointArmsAndDisarmsWithoutHits() {
        DebugService service = createService();

        service.setBreakpoint(0x4000);
        assertTrue(service.getBreakpointHit().isEmpty());

        service.clearBreakpoint(0x4000);
        assertTrue(service.getBreakpointHit().isEmpty());
    }

    @Test
    @DisplayName("Traces start and stop empty")
    void tracesStartAndStopEmpty() {
        DebugService service = createService();

        service.startScreenWriteTrace();
        assertTrue(service.stopScreenWriteTrace().isEmpty());
        assertTrue(service.getScreenWriteTraceDropped() == 0);

        service.startMemoryReadTrace(0x8000, 16);
        assertTrue(service.stopMemoryReadTrace().isEmpty());
        assertTrue(service.getMemoryReadTraceDropped() == 0);

        service.startMemoryWriteTrace(0x8000, 16);
        assertTrue(service.stopMemoryWriteTrace().isEmpty());
        assertTrue(service.getMemoryWriteTraceDropped() == 0);
    }

    @Test
    @DisplayName("Validates trace ranges")
    void validatesTraceRanges() {
        DebugService service = createService();

        assertThrows(IllegalArgumentException.class, () -> service.startMemoryReadTrace(0xFFFF, 2));
        assertThrows(IllegalArgumentException.class, () -> service.startMemoryReadTrace(0x8000, 0));
        assertThrows(IllegalArgumentException.class, () -> service.startMemoryReadTrace(0x8000, 8193));
        assertThrows(IllegalArgumentException.class, () -> service.startMemoryWriteTrace(-1, 1));
        assertThrows(IllegalArgumentException.class, () -> service.startMemoryWriteTrace(0x10000, 1));
    }
}