package machine;

/**
 * Receives emulator status updates (emulation speed, run state) from the emulation thread.
 * Implementations that touch Swing components are responsible for dispatching to the UI thread,
 * mirroring the {@code SwingUtilities.invokeLater} calls the legacy speed-label writes used.
 */
public interface EmulatorStatusListener {

    /** Called when the emulation speed changes or the run state is reported. */
    void onStatus(EmulatorStatus status);
}