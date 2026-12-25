package service;

import java.util.List;
import java.util.Objects;
import java.util.Optional;

import machine.Memory;
import machine.Spectrum;
import org.springframework.beans.factory.ObjectProvider;
import service.dto.BreakpointHitView;
import service.dto.SubroutineCall;
import service.dto.SubroutineResult;
import snapshots.Z80State;
import z80core.Z80;

/**
 * Debugging operations shared by the GUI and the MCP tools: a single execution breakpoint, the
 * bounded screen-write / memory-read / memory-write traces and bounded subroutine invocation.
 *
 * <p>Traces are started and stopped around a block of emulation; the stop methods return immutable
 * snapshots of the captured events together with the number of events dropped when the fixed-capacity
 * buffer overflowed. Subroutine invocation runs a paused machine until its {@code RET} sentinel or
 * the instruction budget is exhausted, capturing reads and writes inside a bounded window and
 * restoring the full machine state afterwards.
 */
public class DebugService {

    /** Largest trace window accepted by the memory tracers, in bytes. */
    private static final int MAX_TRACE_LENGTH = 8192;

    /** Sentinel program counter written below the stack so the routine can {@code RET} to it. */
    private static final int RETURN_ADDRESS = 0xffff;

    private final SpectrumAccess spectrumAccess;

    /** Creates the service bound to the lazily-resolved emulator. */
    public DebugService(ObjectProvider<Spectrum> spectrumProvider) {
        this.spectrumAccess = new SpectrumAccess(spectrumProvider);
    }

    private DebugService(Spectrum fixedSpectrum) {
        this.spectrumAccess = new SpectrumAccess(fixedSpectrum);
    }

    /**
     * Creates a service bound to a fixed emulator instance, for callers that hold the
     * {@code Spectrum} directly instead of resolving it from the application context.
     */
    public static DebugService forSpectrum(Spectrum spectrum) {
        Objects.requireNonNull(spectrum, "spectrum");
        return new DebugService(spectrum);
    }

    /**
     * Arms one execution breakpoint, replacing any previously armed breakpoint.
     *
     * @param address instruction address, normalized to 16 bits
     */
    public void setBreakpoint(int address) {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            spectrum.setMcpBreakpoint(address);
        }
    }

    /**
     * Disarms the execution breakpoint when it matches the given address, clearing its captured hit.
     *
     * @param address instruction address, normalized to 16 bits
     */
    public void clearBreakpoint(int address) {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            spectrum.clearMcpBreakpoint(address);
        }
    }

    /**
     * Returns the register snapshot captured at the last breakpoint hit.
     *
     * @return the captured hit, or empty when no breakpoint has been hit
     */
    public Optional<BreakpointHitView> getBreakpointHit() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        Spectrum.DebugBreakpointHit hit = spectrum.getMcpBreakpointHit();
        if (hit == null) {
            return Optional.empty();
        }
        return Optional.of(new BreakpointHitView(hit.address(), hit.opcode(), hit.cpuState()));
    }

    /** Starts a fresh bounded trace of instructions that modify the display. */
    public void startScreenWriteTrace() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            spectrum.startScreenWriteTrace();
        }
    }

    /**
     * Stops display-write tracing.
     *
     * @return an immutable snapshot of the captured screen-write events
     */
    public List<Spectrum.ScreenWriteTraceEntry> stopScreenWriteTrace() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            return spectrum.stopScreenWriteTrace();
        }
    }

    /** Returns how many screen-write events were dropped by buffer overflow since the trace started. */
    public long getScreenWriteTraceDropped() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            return spectrum.getScreenWriteTraceDropped();
        }
    }

    /**
     * Starts a bounded trace of reads from the inclusive address range.
     *
     * @param start  first traced address, {@code 0x0000..0xFFFF}
     * @param length number of bytes to trace, {@code 1..8192}, not crossing the address space end
     * @throws IllegalArgumentException when the range is invalid
     */
    public void startMemoryReadTrace(int start, int length) {
        requireTraceRange(start, length);
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            spectrum.startMemoryReadTrace(start, length);
        }
    }

    /**
     * Stops memory-read tracing.
     *
     * @return an immutable snapshot of the captured read events
     */
    public List<Spectrum.MemoryReadTraceEntry> stopMemoryReadTrace() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            return spectrum.stopMemoryReadTrace();
        }
    }

    /** Returns how many read events were dropped by buffer overflow since the trace started. */
    public long getMemoryReadTraceDropped() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            return spectrum.getMemoryReadTraceDropped();
        }
    }

    /**
     * Starts a bounded trace of writes to the inclusive address range.
     *
     * @param start  first traced address, {@code 0x0000..0xFFFF}
     * @param length number of bytes to trace, {@code 1..8192}, not crossing the address space end
     * @throws IllegalArgumentException when the range is invalid
     */
    public void startMemoryWriteTrace(int start, int length) {
        requireTraceRange(start, length);
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            spectrum.startMemoryWriteTrace(start, length);
        }
    }

    /**
     * Stops memory-write tracing.
     *
     * @return an immutable snapshot of the captured write events
     */
    public List<Spectrum.MemoryWriteTraceEntry> stopMemoryWriteTrace() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            return spectrum.stopMemoryWriteTrace();
        }
    }

    /** Returns how many write events were dropped by buffer overflow since the trace started. */
    public long getMemoryWriteTraceDropped() {
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            return spectrum.getMemoryWriteTraceDropped();
        }
    }

    /**
     * Invokes a bounded Z80 subroutine on a paused machine with optional register overrides.
     *
     * <p>The routine runs from its entry address until it {@code RET}s to the sentinel written below
     * the (optionally overridden) stack pointer, or until the instruction budget or the decoder step
     * cap is exhausted. Reads and writes inside the bounded trace window are captured. The full machine
     * state — registers, instruction context, clock and the stack region — is restored afterwards.
     *
     * @param call typed invocation input; address/limit/trace-range validation is the caller's job
     * @return the typed outcome, or a failure when the machine is not paused or the stack is unsafe
     */
    public SubroutineResult invokeSubroutine(SubroutineCall call) {
        Objects.requireNonNull(call, "call");
        final Spectrum spectrum = spectrumAccess.spectrum();
        synchronized (spectrum) {
            if (!spectrum.isPaused()) {
                return SubroutineResult.fail("pause emulation before invoking a routine");
            }

            Z80 z80 = spectrum.getZ80();
            Memory memory = spectrum.getMemory();
            Z80State savedState = z80.getZ80State();
            int entrySp = call.sp() == null ? savedState.getRegSP() & 0xffff : call.sp();
            int stackStart = entrySp - 258;
            if (stackStart < 0x4000 || entrySp + 67 > 0xffff) {
                return SubroutineResult.fail(
                        "current stack is too close to ROM for a safe subroutine call");
            }

            Memory.WritableRange stackBackup = memory.captureWritableRange(stackStart, 326);
            if (stackBackup == null) {
                return SubroutineResult.fail("subroutine stack must be writable");
            }
            long originalFrames = spectrum.getClock().getFrames();
            int originalTstates = spectrum.getClock().getTstates();
            int originalTimeout = Math.max(0, spectrum.getClock().getTimeout());
            int frameTstates = spectrum.getSpectrumModel().tstatesFrame;
            int stackPointer = entrySp;
            int instructionsExecuted = 0;
            int decoderSteps = 0;
            int decoderStepLimit = call.instructionLimit() * 16 + 0x10000;
            long callFrames = originalFrames;
            boolean returned = false;
            int savedExecutionBreakpoint = z80.getExecutionBreakpoint();
            int savedPrefix = z80.getPendingPrefixOpcode();
            int savedInstructionAddress = z80.getInstructionAddress();
            int returnAddress = RETURN_ADDRESS;
            List<Spectrum.MemoryReadTraceEntry> memoryReads = List.of();
            List<Spectrum.MemoryWriteTraceEntry> memoryWrites = List.of();
            long readsDropped;
            long writesDropped;

            spectrum.startMemoryReadTrace(call.traceStart(), call.traceLength());
            spectrum.startMemoryWriteTrace(call.traceStart(), call.traceLength());
            try {
                memory.writeByte(stackPointer, (byte) returnAddress);
                memory.writeByte(stackPointer + 1, (byte) (returnAddress >>> 8));
                int argumentAddress = stackPointer + 2;
                for (int argument : call.stackArguments()) {
                    memory.writeByte(argumentAddress, (byte) argument);
                    memory.writeByte(argumentAddress + 1, (byte) (argument >>> 8));
                    argumentAddress += 2;
                }

                Z80State callState = copyZ80State(savedState);
                callState.setRegPC(call.targetAddress());
                callState.setRegSP(stackPointer);
                callState.setHalted(false);
                if (call.af() != null) {
                    callState.setRegA(call.af() >>> 8);
                    callState.setRegF(call.af() & 0xff);
                }
                if (call.bc() != null) {
                    callState.setRegB(call.bc() >>> 8);
                    callState.setRegC(call.bc() & 0xff);
                }
                if (call.de() != null) {
                    callState.setRegD(call.de() >>> 8);
                    callState.setRegE(call.de() & 0xff);
                }
                if (call.hl() != null) {
                    callState.setRegH(call.hl() >>> 8);
                    callState.setRegL(call.hl() & 0xff);
                }
                if (call.ix() != null) {
                    callState.setRegIX(call.ix());
                }
                if (call.iy() != null) {
                    callState.setRegIY(call.iy());
                }
                z80.setExecutionBreakpoint(-1);
                z80.restoreInstructionContext(0, call.targetAddress());
                z80.setZ80State(callState);
                spectrum.getClock().restore(originalFrames, 0);

                while (instructionsExecuted < call.instructionLimit()
                        && decoderSteps < decoderStepLimit) {
                    if (z80.getRegPC() == returnAddress && z80.getPendingPrefixOpcode() == 0) {
                        break;
                    }
                    if (spectrum.getClock().getTstates() >= frameTstates - 64) {
                        callFrames++;
                        spectrum.getClock().restore(callFrames, 0);
                    }
                    int statesLimit = spectrum.getClock().getTstates() + 1;
                    z80.execute(statesLimit);
                    decoderSteps++;
                    if (z80.getPendingPrefixOpcode() == 0) {
                        instructionsExecuted++;
                    }
                }
                returned = z80.getRegPC() == returnAddress && z80.getPendingPrefixOpcode() == 0
                        && z80.getLastReturnStackPointer() == stackPointer;
            } finally {
                memoryReads = spectrum.stopMemoryReadTrace();
                memoryWrites = spectrum.stopMemoryWriteTrace();
                readsDropped = spectrum.getMemoryReadTraceDropped();
                writesDropped = spectrum.getMemoryWriteTraceDropped();
                stackBackup.restore();
                spectrum.invalidateScreen(false);
                z80.setZ80State(savedState);
                z80.restoreInstructionContext(savedPrefix, savedInstructionAddress);
                spectrum.getClock().restore(originalFrames, originalTstates, originalTimeout);
                z80.setExecutionBreakpoint(savedExecutionBreakpoint);
            }

            return SubroutineResult.ok(call.targetAddress(), returned, instructionsExecuted,
                    callFrames - originalFrames, call.traceStart(), call.traceLength(),
                    memoryReads, readsDropped, memoryWrites, writesDropped);
        }
    }

    private static Z80State copyZ80State(Z80State state) {
        Z80State copy = new Z80State();
        copy.setRegAF(state.getRegAF());
        copy.setRegBC(state.getRegBC());
        copy.setRegDE(state.getRegDE());
        copy.setRegHL(state.getRegHL());
        copy.setRegAFx(state.getRegAFx());
        copy.setRegBCx(state.getRegBCx());
        copy.setRegDEx(state.getRegDEx());
        copy.setRegHLx(state.getRegHLx());
        copy.setRegPC(state.getRegPC());
        copy.setRegSP(state.getRegSP());
        copy.setRegIX(state.getRegIX());
        copy.setRegIY(state.getRegIY());
        copy.setRegI(state.getRegI());
        copy.setRegR(state.getRegR());
        copy.setMemPtr(state.getMemPtr());
        copy.setHalted(state.isHalted());
        copy.setIFF1(state.isIFF1());
        copy.setIFF2(state.isIFF2());
        copy.setIM(state.getIM());
        copy.setINTLine(state.isINTLine());
        copy.setPendingEI(state.isPendingEI());
        copy.setNMI(state.isNMI());
        copy.setFlagQ(state.isFlagQ());
        return copy;
    }

    private static void requireTraceRange(int start, int length) {
        if (start < 0 || start > 0xffff || length < 1 || length > MAX_TRACE_LENGTH
                || length > 0x10000 - start) {
            throw new IllegalArgumentException(
                    "Memory range must be within 0x0000-0xFFFF and at most " + MAX_TRACE_LENGTH + " bytes");
        }
    }
}
