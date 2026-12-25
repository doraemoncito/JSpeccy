package service.dto;

import java.util.Objects;

/**
 * Typed outcome of a tape load (insert) operation.
 *
 * @param success whether the tape image was inserted into the deck
 * @param file    path of the tape that was loaded (or attempted)
 * @param loading {@code "fast"} when a keyboard-bootstrap auto-load was scheduled,
 *                {@code null} when the tape was only inserted
 * @param error   error message; empty on success
 */
public record TapeLoadResult(boolean success, String file, String loading, String error) {

    public TapeLoadResult {
        file = Objects.requireNonNull(file, "file");
        error = error == null ? "" : error;
    }

    /** Builds a successful insert result for a tape that was not auto-loaded. */
    public static TapeLoadResult ok(String file) {
        return new TapeLoadResult(true, file, null, "");
    }

    /** Builds a successful insert result that scheduled a fast keyboard auto-load. */
    public static TapeLoadResult fast(String file) {
        return new TapeLoadResult(true, file, "fast", "");
    }

    /** Builds a failed insert result carrying the error message. */
    public static TapeLoadResult fail(String file, String error) {
        return new TapeLoadResult(false, file, null, error);
    }
}
