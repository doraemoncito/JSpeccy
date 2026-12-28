package service.dto;

/**
 * Caller-controlled variations of a tape load (insert) operation.
 *
 * <p>The GUI and the MCP tools share {@code TapeService.loadTape} but differ in the auto-load
 * behaviour that was already distinct before the service layer existed: the MCP {@code loadTape}
 * tool only auto-loads {@code .tap}/{@code .tzx} images, resumes emulation when paused and starts a
 * bounded bootstrap waiter that begins playback once the keyboard bootstrap has advanced far enough
 * (reported as {@code loading: "fast"}), while the GUI merely sets the emulator's {@code autoLoadTape}
 * flag and lets its own running emulation thread perform the bootstrap.
 *
 * @param fastAutoLoad whether the MCP "fast load" behaviour applies: gate auto-load on the
 *                     {@code .tap}/{@code .tzx} extension, resume emulation when paused, schedule the
 *                     bootstrap waiter and report the load as fast
 */
public record TapeLoadOptions(boolean fastAutoLoad) {

    /** GUI variant: set the {@code autoLoadTape} flag only; no extension gate, resume or waiter. */
    public static TapeLoadOptions forGui() {
        return new TapeLoadOptions(false);
    }

    /** MCP variant: extension-gated fast auto-load with resume and a bootstrap waiter. */
    public static TapeLoadOptions forMcp() {
        return new TapeLoadOptions(true);
    }
}