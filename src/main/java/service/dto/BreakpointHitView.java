package service.dto;

import snapshots.Z80State;

/**
 * CPU context captured when the configured execution breakpoint was reached.
 *
 * @param address  program counter of the instruction that triggered the breakpoint
 * @param opcode   the opcode byte fetched at that address
 * @param cpuState full register snapshot at the breakpoint
 */
public record BreakpointHitView(int address, int opcode, Z80State cpuState) {
}
