package service.dto;

import java.util.List;

import machine.Spectrum;

/**
 * Typed outcome of a bounded subroutine invocation.
 *
 * @param success       whether the routine could be invoked at all
 * @param address       subroutine entry address that was invoked
 * @param returned      whether the routine reached its {@code RET} sentinel
 * @param instructions  number of instructions executed before stopping
 * @param frames        clock frames advanced during the call
 * @param traceStart    first address of the bounded memory trace window
 * @param traceLength   number of bytes of the memory trace window
 * @param memoryReads   captured read events inside the trace window
 * @param readsDropped  read events dropped by buffer overflow
 * @param memoryWrites  captured write events inside the trace window
 * @param writesDropped write events dropped by buffer overflow
 * @param error         failure reason; empty on success
 */
public record SubroutineResult(boolean success, int address, boolean returned, int instructions,
                               long frames, int traceStart, int traceLength,
                               List<Spectrum.MemoryReadTraceEntry> memoryReads, long readsDropped,
                               List<Spectrum.MemoryWriteTraceEntry> memoryWrites, long writesDropped,
                               String error) {

    public SubroutineResult {
        memoryReads = memoryReads == null ? List.of() : List.copyOf(memoryReads);
        memoryWrites = memoryWrites == null ? List.of() : List.copyOf(memoryWrites);
        error = error == null ? "" : error;
    }

    /** Builds a successful invocation result carrying the captured trace. */
    public static SubroutineResult ok(int address, boolean returned, int instructions, long frames,
                                      int traceStart, int traceLength,
                                      List<Spectrum.MemoryReadTraceEntry> memoryReads, long readsDropped,
                                      List<Spectrum.MemoryWriteTraceEntry> memoryWrites, long writesDropped) {
        return new SubroutineResult(true, address, returned, instructions, frames, traceStart, traceLength,
                memoryReads, readsDropped, memoryWrites, writesDropped, "");
    }

    /** Builds a failed invocation result carrying the error message. */
    public static SubroutineResult fail(String error) {
        return new SubroutineResult(false, 0, false, 0, 0, 0, 0,
                List.of(), 0L, List.of(), 0L, error);
    }
}
