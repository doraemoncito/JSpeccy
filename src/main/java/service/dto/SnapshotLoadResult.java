package service.dto;

import java.util.Objects;

import machine.MachineTypes;

/**
 * Typed outcome of a snapshot load operation.
 *
 * @param success           whether the snapshot was restored into the emulator
 * @param file              path of the snapshot that was loaded (or attempted)
 * @param model             hardware model restored by the snapshot, {@code null} on failure
 * @param error             localized error key/message; empty on success
 * @param missingLinkedTape path of an SZX linked tape file that could not be found when the GUI
 *                          load requested the bundled tape; empty when the tape was found, when the
 *                          snapshot carries no linked tape, or for callers that skip SZX tapes
 */
public record SnapshotLoadResult(boolean success, String file, MachineTypes model, String error,
                                 String missingLinkedTape) {

    public SnapshotLoadResult {
        file = Objects.requireNonNull(file, "file");
        error = error == null ? "" : error;
        missingLinkedTape = missingLinkedTape == null ? "" : missingLinkedTape;
    }

    /** Builds a successful load result carrying the restored hardware model. */
    public static SnapshotLoadResult ok(String file, MachineTypes model) {
        return ok(file, model, "");
    }

    /** Builds a successful load result that also reports a missing SZX linked tape path. */
    public static SnapshotLoadResult ok(String file, MachineTypes model, String missingLinkedTape) {
        return new SnapshotLoadResult(true, file, Objects.requireNonNull(model, "model"), "",
                missingLinkedTape);
    }

    /** Builds a failed load result carrying the error message. */
    public static SnapshotLoadResult fail(String file, String error) {
        return new SnapshotLoadResult(false, file, null, error, "");
    }
}
