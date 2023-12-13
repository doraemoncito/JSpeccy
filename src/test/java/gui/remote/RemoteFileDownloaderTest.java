package gui.remote;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.net.URISyntaxException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

/** Verifies that remote archive downloads are saved unchanged and then referenced from their local copy. */
class RemoteFileDownloaderTest {

    @TempDir
    Path temporaryDirectory;

    /** Preserves every byte of the ZIP archive and retains its original filename in the download folder. */
    @Test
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