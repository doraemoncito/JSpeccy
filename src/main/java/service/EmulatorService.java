package service;

import java.util.Objects;

/**
 * Thin facade that composes the domain services behind a single injectable bean.
 *
 * <p>The GUI and the MCP tools share one typed service layer through this facade instead of each
 * re-implementing emulator orchestration. It intentionally exposes the domain services rather than
 * re-declaring every operation, so each workflow keeps a single, focused API:
 *
 * <ul>
 *   <li>{@link EmulatorLifecycleService} — start/pause/reset/model</li>
 *   <li>{@link SnapshotService} — snapshot load/save</li>
 *   <li>{@link TapeService} — tape insert/play/stop/eject and ROM cartridges</li>
 *   <li>{@link EmulatorStateService} — CPU state, memory and status</li>
 *   <li>{@link DebugService} — breakpoints and traces</li>
 * </ul>
 */
public class EmulatorService {

    private final EmulatorLifecycleService lifecycle;
    private final SnapshotService snapshots;
    private final TapeService tapes;
    private final EmulatorStateService state;
    private final DebugService debug;

    /** Creates the facade from the five domain services. */
    public EmulatorService(EmulatorLifecycleService lifecycle,
                           SnapshotService snapshots,
                           TapeService tapes,
                           EmulatorStateService state,
                           DebugService debug) {
        this.lifecycle = Objects.requireNonNull(lifecycle, "lifecycle");
        this.snapshots = Objects.requireNonNull(snapshots, "snapshots");
        this.tapes = Objects.requireNonNull(tapes, "tapes");
        this.state = Objects.requireNonNull(state, "state");
        this.debug = Objects.requireNonNull(debug, "debug");
    }

    /** Returns the run-state operations (start, pause, reset, model). */
    public EmulatorLifecycleService lifecycle() {
        return lifecycle;
    }

    /** Returns the snapshot load/save operations. */
    public SnapshotService snapshots() {
        return snapshots;
    }

    /** Returns the tape deck and ROM cartridge operations. */
    public TapeService tapes() {
        return tapes;
    }

    /** Returns the CPU state, memory and status operations. */
    public EmulatorStateService state() {
        return state;
    }

    /** Returns the breakpoint and trace operations. */
    public DebugService debug() {
        return debug;
    }
}
