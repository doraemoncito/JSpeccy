package service.dto;

import machine.MachineTypes;

/**
 * High-level emulator status: run state, hardware model, tape deck state and clock position.
 *
 * @param paused      whether emulation is paused
 * @param model       active hardware model
 * @param tapePlaying whether a tape is currently being played
 * @param tapeReady   whether a tape is inserted and ready to play
 * @param tapeBlock   index of the currently selected tape block
 * @param tapeBlocks  total number of tape blocks
 * @param tapeAtEnd   whether playback has reached the end of the tape
 * @param frames      number of frames emulated since the last reset
 */
public record EmulatorStatusView(
        boolean paused, MachineTypes model,
        boolean tapePlaying, boolean tapeReady,
        int tapeBlock, int tapeBlocks, boolean tapeAtEnd,
        long frames) {
}
