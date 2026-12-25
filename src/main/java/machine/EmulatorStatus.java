package machine;

/**
 * Snapshot of the emulator run state delivered to {@link EmulatorStatusListener}s whenever the
 * emulation speed changes.
 *
 * @param speedPercent current emulation speed as a percentage — the value the GUI speed
 *                      indicator renders; always the same figure the legacy speed label showed
 * @param running       {@code true} when the emulation thread is advancing frames
 */
public record EmulatorStatus(int speedPercent, boolean running) {
}