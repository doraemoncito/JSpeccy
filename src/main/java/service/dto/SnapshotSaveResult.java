package service.dto;

import java.util.Objects;

/**
 * Typed outcome of a snapshot save operation.
 *
 * @param success whether the snapshot was written to disk
 * @param file    path of the snapshot that was saved (or attempted)
 * @param error   error key/message; empty on success
 */
public record SnapshotSaveResult(boolean success, String file, String error) {

    public SnapshotSaveResult {
        file = Objects.requireNonNull(file, "file");
        error = error == null ? "" : error;
    }

    /** Builds a successful save result. */
    public static SnapshotSaveResult ok(String file) {
        return new SnapshotSaveResult(true, file, "");
    }

    /** Builds a failed save result carrying the error message. */
    public static SnapshotSaveResult fail(String file, String error) {
        return new SnapshotSaveResult(false, file, error);
    }
}
