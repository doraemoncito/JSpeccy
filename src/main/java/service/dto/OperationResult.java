package service.dto;

/**
 * Typed outcome of simple emulator operations (tape play/stop/eject, ROM insert/eject,
 * memory writes) that succeed or fail with a single message.
 *
 * @param success whether the operation completed
 * @param message human-readable detail on success; empty on failure
 * @param error   error message; empty on success
 */
public record OperationResult(boolean success, String message, String error) {

    public OperationResult {
        message = message == null ? "" : message;
        error = error == null ? "" : error;
    }

    /** Builds a successful result carrying a detail message. */
    public static OperationResult ok(String message) {
        return new OperationResult(true, message, "");
    }

    /** Builds a successful result with no detail message. */
    public static OperationResult ok() {
        return new OperationResult(true, "", "");
    }

    /** Builds a failed result carrying the error message. */
    public static OperationResult fail(String error) {
        return new OperationResult(false, "", error);
    }
}
