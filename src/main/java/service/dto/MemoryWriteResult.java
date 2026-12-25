package service.dto;

/**
 * Typed outcome of a memory write operation.
 *
 * @param success      whether every byte was written
 * @param address      start address the bytes were written to
 * @param bytesWritten number of bytes written (0 on failure)
 * @param error        error message (e.g. a read-only address); empty on success
 */
public record MemoryWriteResult(boolean success, int address, int bytesWritten, String error) {

    public MemoryWriteResult {
        error = error == null ? "" : error;
    }

    /** Builds a successful write result. */
    public static MemoryWriteResult ok(int address, int bytesWritten) {
        return new MemoryWriteResult(true, address, bytesWritten, "");
    }

    /** Builds a failed write result carrying the error message. */
    public static MemoryWriteResult fail(int address, String error) {
        return new MemoryWriteResult(false, address, 0, error);
    }
}
