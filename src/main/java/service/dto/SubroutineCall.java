package service.dto;

import java.util.List;

/**
 * Typed input for invoking a bounded Z80 subroutine on a paused emulator.
 *
 * @param targetAddress    subroutine entry address, {@code 0x0000..0xFFFE}
 * @param instructionLimit maximum number of decoded instructions, {@code 1..100000}
 * @param traceStart       first address of the bounded memory trace window
 * @param traceLength      number of bytes of the memory trace window, {@code 1..8192}
 * @param af               optional AF register override
 * @param bc               optional BC register override
 * @param de               optional DE register override
 * @param hl               optional HL register override
 * @param ix               optional IX register override
 * @param iy               optional IY register override
 * @param sp               optional stack pointer override
 * @param stackArguments   16-bit values placed above the return address on the stack
 */
public record SubroutineCall(int targetAddress, int instructionLimit, int traceStart, int traceLength,
                             Integer af, Integer bc, Integer de, Integer hl,
                             Integer ix, Integer iy, Integer sp,
                             List<Integer> stackArguments) {

    public SubroutineCall {
        stackArguments = stackArguments == null ? List.of() : List.copyOf(stackArguments);
    }
}
