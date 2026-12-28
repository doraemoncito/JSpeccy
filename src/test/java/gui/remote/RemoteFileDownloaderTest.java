package gui.remote;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URISyntaxException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;

/** Verifies that remote archive downloads are saved unchanged and then referenced from their local copy. */
class RemoteFileDownloaderTest {

    @TempDir
    Path temporaryDirectory;

    /** Preserves every byte of the ZIP archive and retains its original filename in the download folder. */
    @Test
    @DisplayName("Download saves entire archive and returns local archive source")
    void download_savesEntireArchiveAndReturnsLocalArchiveSource() throws IOException, URISyntaxException {

        byte[] archiveBytes = createArchive();
        Path source = temporaryDirectory.resolve("Hobbit128(Kayamon).tap.zip");
        Files.write(source, archiveBytes);
        Path destination = temporaryDirectory.resolve("Downloads").resolve("JSpeccy");
        RemoteRestFile remoteFile = new RemoteRestFile("/games/Hobbit128.tap", "The Hobbit", source.toUri().toURL(),
                false, "Tape (TAP)", null);

        RemoteRestFile downloadedFile = RemoteFileDownloader.download(remoteFile, destination);
        Path savedArchive = Path.of(downloadedFile.getUrl().toURI());

        assertEquals(destination.resolve("Hobbit128(Kayamon).tap.zip"), savedArchive);
        assertArrayEquals(archiveBytes, Files.readAllBytes(savedArchive));
    }

    /** Leaves an older completed archive untouched when the new remote source cannot be opened. */
    @Test
    @DisplayName("Download failed transfer does not replace existing archive")
    void download_failedTransferDoesNotReplaceExistingArchive() throws IOException {

        Path destination = temporaryDirectory.resolve("Downloads").resolve("JSpeccy");
        Files.createDirectories(destination);
        byte[] existingArchive = new byte[]{0x01, 0x02, 0x03};
        Path savedArchive = destination.resolve("failed.zip");
        Files.write(savedArchive, existingArchive);
        Path missingSource = temporaryDirectory.resolve("missing").resolve("failed.zip");
        RemoteRestFile remoteFile = new RemoteRestFile("/games/failed.tap", "Failed", missingSource.toUri().toURL(),
                false, "Tape (TAP)", null);

        assertThrows(IOException.class, () -> RemoteFileDownloader.download(remoteFile, destination));

        assertArrayEquals(existingArchive, Files.readAllBytes(savedArchive));
    }

    /** Computes the destination a download would use without creating anything on disk. */
    @Test
    @DisplayName("Target path reports destination without downloading")
    void targetPath_reportsDestinationWithoutDownloading() throws IOException, URISyntaxException {

        Path source = temporaryDirectory.resolve("game.tap.zip");
        Files.write(source, createArchive());
        Path destination = temporaryDirectory.resolve("Downloads").resolve("JSpeccy");
        RemoteRestFile remoteFile = new RemoteRestFile("/games/game.tap", "Game", source.toUri().toURL(),
                false, "Tape (TAP)", null);

        Path target = RemoteFileDownloader.targetPath(remoteFile, destination);

        assertEquals(destination.resolve("game.tap.zip"), target);
        assertFalse(Files.exists(destination), "targetPath must not create the download directory");
        assertFalse(Files.exists(target), "targetPath must not create the destination file");
    }

    /** Rejects remote URLs whose last path component is not a usable filename. */
    @Test
    @DisplayName("Target path rejects urls without valid filename")
    void targetPath_rejectsUrlsWithoutValidFilename() throws MalformedURLException {

        RemoteRestFile directoryLike = new RemoteRestFile("/games/", "Folder",
                new URL("file", null, "/games/"), false, "Tape (TAP)", null);

        assertThrows(IOException.class, () -> RemoteFileDownloader.targetPath(directoryLike, temporaryDirectory));
    }

    /** A transfer whose cancel flag is already set aborts promptly without leaving any partial output. */
    @Test
    @DisplayName("Download cancel requested aborts and leaves no partial archive")
    void download_cancelRequested_abortsAndLeavesNoPartialArchive() throws IOException, URISyntaxException {

        Path source = temporaryDirectory.resolve("cancelled.tap.zip");
        Files.write(source, createArchive());
        Path destination = temporaryDirectory.resolve("Downloads").resolve("JSpeccy");
        RemoteRestFile remoteFile = new RemoteRestFile("/games/cancelled.tap", "Cancelled", source.toUri().toURL(),
                false, "Tape (TAP)", null);

        assertThrows(IOException.class,
                () -> RemoteFileDownloader.download(remoteFile, destination, () -> true));

        assertFalse(Files.exists(destination.resolve("cancelled.tap.zip")),
                "a cancelled download must not leave an archive at the destination");
        try (var entries = Files.list(destination)) {
            assertFalse(entries.anyMatch(path -> path.getFileName().toString().startsWith(".jspeccy-download-")),
                    "a cancelled download must delete its temporary file");
        }
    }

    /** A cancel flag that never triggers completes the transfer exactly like the plain download. */
    @Test
    @DisplayName("Download cancel not requested completes normally")
    void download_cancelNotRequested_completesNormally() throws IOException, URISyntaxException {

        byte[] archiveBytes = createArchive();
        Path source = temporaryDirectory.resolve("completed.tap.zip");
        Files.write(source, archiveBytes);
        Path destination = temporaryDirectory.resolve("Downloads").resolve("JSpeccy");
        RemoteRestFile remoteFile = new RemoteRestFile("/games/completed.tap", "Completed", source.toUri().toURL(),
                false, "Tape (TAP)", null);

        RemoteRestFile downloadedFile = RemoteFileDownloader.download(remoteFile, destination, () -> false);

        Path savedArchive = Path.of(downloadedFile.getUrl().toURI());
        assertEquals(destination.resolve("completed.tap.zip"), savedArchive);
        assertArrayEquals(archiveBytes, Files.readAllBytes(savedArchive));
    }

    /** Builds a multi-entry archive so the regression checks the complete ZIP, not just its extracted game payload. */
    private byte[] createArchive() throws IOException {

        ByteArrayOutputStream archive = new ByteArrayOutputStream();
        try (ZipOutputStream zip = new ZipOutputStream(archive)) {
            zip.putNextEntry(new ZipEntry("folder/Hobbit.tap"));
            zip.write(new byte[]{0x13, 0x37, 0x01, 0x02});
            zip.closeEntry();
            zip.putNextEntry(new ZipEntry("metadata.txt"));
            zip.write("complete archive".getBytes(java.nio.charset.StandardCharsets.UTF_8));
            zip.closeEntry();
        }
        return archive.toByteArray();
    }
}