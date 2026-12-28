package gui.remote;

import snapshots.SnapshotException;
import snapshots.SnapshotZ80;
import snapshots.SpectrumState;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

public final class RemoteSnapshotLoader {

    private static final int MAX_SNAPSHOT_SIZE = 1024 * 1024;

    private RemoteSnapshotLoader() {
    }

    public static SpectrumState load(RemoteRestFile remoteFile) throws SnapshotException {

        if (remoteFile.getUrl() == null) {
            throw new SnapshotException("FILE_READ_ERROR");
        }

        try (ZipInputStream zipInputStream = new ZipInputStream(remoteFile.getUrl().openStream())) {
            ZipEntry entry;
            while ((entry = zipInputStream.getNextEntry()) != null) {
                if (!entry.isDirectory() && entry.getName().toLowerCase(Locale.ROOT).endsWith(".z80")) {
                    return new SnapshotZ80().load(readSnapshot(zipInputStream));
                }
            }
        } catch (IOException ex) {
            throw new SnapshotException("FILE_READ_ERROR", ex);
        }

        throw new SnapshotException("FILE_READ_ERROR");
    }

    private static byte[] readSnapshot(ZipInputStream zipInputStream) throws IOException, SnapshotException {

        ByteArrayOutputStream snapshot = new ByteArrayOutputStream();
        byte[] buffer = new byte[8192];
        int bytesRead;
        while ((bytesRead = zipInputStream.read(buffer)) != -1) {
            if (snapshot.size() + bytesRead > MAX_SNAPSHOT_SIZE) {
                throw new SnapshotException("FILE_SIZE_ERROR");
            }
            snapshot.write(buffer, 0, bytesRead);
        }
        return snapshot.toByteArray();
    }
}