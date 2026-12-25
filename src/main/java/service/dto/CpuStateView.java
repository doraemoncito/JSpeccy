package service.dto;

import machine.MachineTypes;
import z80core.Z80.IntMode;

/**
 * Immutable snapshot of the Z80 CPU register state plus the active hardware model.
 *
 * @param pc     program counter
 * @param sp     stack pointer
 * @param hl     HL register pair
 * @param de     DE register pair
 * @param bc     BC register pair
 * @param af     AF register pair (F occupies the low byte)
 * @param ix     IX index register
 * @param iy     IY index register
 * @param i      interrupt vector
 * @param r      refresh register
 * @param iff1   first interrupt flip-flop
 * @param iff2   second interrupt flip-flop
 * @param halted whether the CPU is executing HALT
 * @param im     active interrupt mode
 * @param model  active hardware model
 */
public record CpuStateView(
        int pc, int sp, int hl, int de, int bc, int af,
        int ix, int iy, int i, int r,
        boolean iff1, boolean iff2, boolean halted,
        IntMode im, MachineTypes model) {
}
