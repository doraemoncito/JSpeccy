package gui.remote;

import lombok.extern.slf4j.Slf4j;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.net.URLConnection;
import java.nio.file.AtomicMoveNotSupportedException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.Objects;
import java.util.function.BooleanSupplier;

/**
 * Saves complete remote game archives to a local directory before the emulator reads their contents.
 * A temporary file keeps an interrupted transfer from leaving a partial archive at the final destination.
 */
@Slf4j
public final class RemoteFileDownloader {

    private static final int CONNECT_TIMEOUT_MILLIS = 15_000;
    private static final int READ_TIMEOUT_MILLIS = 60_000;

    /** Prevents construction because all downloads use the static, filesystem-explicit operation below. */
    private RemoteFileDownloader() {
    }

    /**
     * Computes the local path the remote archive would be saved to, without downloading anything.
     * Callers can use it to detect an existing destination before starting a transfer that would
     * replace it.
     */
    public static Path targetPath(final RemoteRestFile remoteFile, final Path downloadDirectory)
            throws IOException {

        Objects.requireNonNull(remoteFile, "remoteFile");
        Objects.requireNonNull(downloadDirectory, "downloadDirectory");
        URL sourceUrl = remoteFile.getUrl();
        if (sourceUrl == null) {
            throw new IOException("The selected remote catalogue entry has no download URL");
        }

        Path targetDirectory = downloadDirectory.toAbsolutePath().normalize();
        Path target = targetDirectory.resolve(archiveFileName(sourceUrl)).normalize();
        if (!target.getParent().equals(targetDirectory)) {
            throw new IOException("Remote archive filename resolves outside the download directory");
        }
        return target;
    }

    /** Downloads the original archive byte-for-byte and returns a remote file view backed by that saved copy. */
    public static RemoteRestFile download(final RemoteRestFile remoteFile, final Path downloadDirectory)
            throws IOException {

        return download(remoteFile, downloadDirectory, () -> false);
    }

    /**
     * Downloads the original archive while honouring cooperative cancellation: the transfer checks
     * {@code cancelRequested} between chunks and aborts with an {@link IOException} when it becomes
     * {@code true}, so a long download can be stopped from another thread instead of blocking the
     * caller (for example the Swing event thread) for the whole 60-second read timeout.
     */
    public static RemoteRestFile download(final RemoteRestFile remoteFile, final Path downloadDirectory,
                                          final BooleanSupplier cancelRequested)
            throws IOException {

        Objects.requireNonNull(remoteFile, "remoteFile");
        Objects.requireNonNull(downloadDirectory, "downloadDirectory");
        Objects.requireNonNull(cancelRequested, "cancelRequested");
        URL sourceUrl = remoteFile.getUrl();
        if (sourceUrl == null) {
            throw new IOException("The selected remote catalogue entry has no download URL");
        }

        Path targetDirectory = downloadDirectory.toAbsolutePath().normalize();
        Files.createDirectories(targetDirectory);
        Path target = targetPath(remoteFile, downloadDirectory);

        Path temporaryFile = Files.createTempFile(targetDirectory, ".jspeccy-download-", ".part");
        try {
            URLConnection connection = sourceUrl.openConnection();
            connection.setConnectTimeout(CONNECT_TIMEOUT_MILLIS);
            connection.setReadTimeout(READ_TIMEOUT_MILLIS);
            copyWithCancellation(connection.getInputStream(), temporaryFile, cancelRequested);

            moveCompletedArchive(temporaryFile, target);
            long downloadedBytes = Files.size(target);
            log.info("Saved complete remote archive '{}' ({} bytes) to '{}'", sourceUrl, downloadedBytes, target);
            return remoteFile.withDownloadedArchive(target);
        } finally {
            Files.deleteIfExists(temporaryFile);
        }
    }

    /**
     * Streams the response body into the temporary file chunk by chunk, checking the cancellation
     * flag before writing each chunk so an abandoned transfer stops promptly and leaves no partial
     * archive behind (the caller deletes the temporary file in its {@code finally} block).
     */
    private static void copyWithCancellation(final InputStream input, final Path temporaryFile,
                                             final BooleanSupplier cancelRequested) throws IOException {

        byte[] buffer = new byte[8192];
        try (InputStream source = input; OutputStream target = Files.newOutputStream(temporaryFile)) {
            int read;
            while ((read = source.read(buffer)) != -1) {
                if (cancelRequested.getAsBoolean()) {
                    throw new IOException("Download cancelled");
                }
                target.write(buffer, 0, read);
            }
        }
    }

    /** Extracts only the final URL path component to prevent server paths from becoming local directories. */
    private static String archiveFileName(final URL sourceUrl) throws IOException {

        URI sourceUri;
        try {
            sourceUri = sourceUrl.toURI();
        } catch (URISyntaxException exception) {
            throw new IOException("Remote archive URL is not a valid URI", exception);
        }

        String path = sourceUri.getPath();
        int lastSeparator = path == null ? -1 : path.lastIndexOf('/');
        String fileName = path == null ? "" : path.substring(lastSeparator + 1);
        if (fileName.isBlank() || fileName.equals(".") || fileName.equals("..")) {
            throw new IOException("Remote archive URL does not contain a valid filename");
        }
        return fileName;
    }

    /** Replaces the destination only after the temporary file contains the entire successful response. */
    private static void moveCompletedArchive(final Path temporaryFile, final Path target) throws IOException {

        try {
            Files.move(temporaryFile, target, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
        } catch (AtomicMoveNotSupportedException exception) {
            Files.move(temporaryFile, target, StandardCopyOption.REPLACE_EXISTING);
        }
    }
}