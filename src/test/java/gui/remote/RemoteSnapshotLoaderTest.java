package gui.remote;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import snapshots.SnapshotException;
import snapshots.SpectrumState;

import java.io.File;
import java.io.IOException;
import java.nio.file.Path;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

class RemoteSnapshotLoaderTest {

    @TempDir
    Path tempDir;

    @Test
    @DisplayName("Load reads z80 snapshot from remote zip URL")
    void load_readsZ80SnapshotFromRemoteZipUrl() throws IOException, SnapshotException {

        byte[] snapshot = new byte[30 + 3 * 0x4000];
        snapshot[6] = 0x34;
        snapshot[7] = 0x12;
        File archive = createArchive("folder/game.Z80", snapshot);
        RemoteRestFile remoteFile = new RemoteRestFile(
                "/pub/game.z80", "game.z80", archive.toURI().toURL(), false, "Snapshot (Z80)", null);

        SpectrumState state = RemoteSnapshotLoader.load(remoteFile);

        assertEquals(0x1234, state.getZ80State().getRegPC());
    }

    @Test
    @DisplayName("Load throws read error when archive contains no z80 snapshot")
    void load_throwsReadErrorWhenArchiveContainsNoZ80Snapshot() throws IOException {

        File archive = createArchive("readme.txt", new byte[]{1, 2, 3});
        RemoteRestFile remoteFile = new RemoteRestFile(
                "/pub/game.z80", "game.z80", archive.toURI().toURL(), false, "Snapshot (Z80)", null);

        SnapshotException exception = assertThrows(SnapshotException.class, () -> RemoteSnapshotLoader.load(remoteFile));

        assertEquals("FILE_READ_ERROR", exception.getMessage());
    }

    private File createArchive(String entryName, byte[] contents) throws IOException {

        File archive = tempDir.resolve("snapshot.zip").toFile();
        try (ZipOutputStream zipOutputStream = new ZipOutputStream(java.nio.file.Files.newOutputStream(archive.toPath()))) {
            zipOutputStream.putNextEntry(new ZipEntry(entryName));
            zipOutputStream.write(contents);
            zipOutputStream.closeEntry();
        }
        return archive;
    }
}