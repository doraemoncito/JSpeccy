package service.dto;

import java.util.Objects;

/**
 * Caller-controlled variations of a snapshot load operation.
 *
 * <p>The GUI and the MCP tools share {@code SnapshotService.load} but differ in two behaviours that
 * were already distinct before the service layer existed: the GUI inserts the tape carried by an SZX
 * snapshot (embedded or linked) while the MCP {@code loadSnapshot} tool ignores it, and the MCP tool
 * cancels any pending tape auto-play bootstrap by bumping its generation counter under the emulator
 * lock before the machine state is restored.
 *
 * @param insertSzxBundledTape      whether an SZX snapshot's embedded or linked tape is inserted
 * @param cancelPendingTapeAutoPlay hook invoked under the emulator lock before the state is
 *                                  restored; cancels a pending tape bootstrap waiter
 */
public record SnapshotLoadOptions(boolean insertSzxBundledTape, Runnable cancelPendingTapeAutoPlay) {

    public SnapshotLoadOptions {
        Objects.requireNonNull(cancelPendingTapeAutoPlay, "cancelPendingTapeAutoPlay");
    }

    /** GUI variant: inserts the SZX bundled tape and cancels no pending bootstrap. */
    public static SnapshotLoadOptions forGui() {
        return new SnapshotLoadOptions(true, () -> { });
    }

    /**
     * MCP variant: ignores the SZX bundled tape and cancels a pending bootstrap through the given
     * hook (the MCP tools bump their {@code tapeAutoPlayGeneration} counter with it).
     */
    public static SnapshotLoadOptions forMcp(Runnable cancelPendingTapeAutoPlay) {
        return new SnapshotLoadOptions(false,
                Objects.requireNonNull(cancelPendingTapeAutoPlay, "cancelPendingTapeAutoPlay"));
    }
}