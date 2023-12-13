package gui.remote;

import lombok.EqualsAndHashCode;
import lombok.Getter;
import lombok.extern.slf4j.Slf4j;

import java.io.File;
import java.net.URL;

/**
 * Represents one catalogue entry in the remote ZXInfo filesystem while preserving its logical game-file name.
 * A downloaded copy can point at a local archive without changing the virtual path used by the chooser filters.
 */
@EqualsAndHashCode(callSuper = true)
@Getter
@Slf4j
public class RemoteRestFile extends File {

    private final URL url;

    // Human-readable catalogue title shown in the remote game picker.
    private final String description;

    // Human-readable file-format label used by the chooser renderer.
    private final String typeDescription;

    // Identifies whether this virtual catalogue entry represents a folder or a downloadable file.
    private final boolean isDirectory;

    private final RemoteRestFile parentFile;

    /** Creates a virtual remote entry with a URL for its remote source or downloaded archive. */
    public RemoteRestFile(
            final String pathname,
            final String description,
            final URL url,
            final boolean isDirectory,
            final String typeDescription,
            final RemoteRestFile parentFile) {

        /* Remove the zip extension from the virtual path so format filters see the game file's actual extension.
         * The associated URL still identifies the downloadable archive, which retains its .zip suffix on disk.
         */
        super(pathname.replace(".zip", ""));
        this.description = description;
        this.url = url;
        this.isDirectory = isDirectory;
        this.typeDescription = typeDescription;
        this.parentFile = parentFile;
    }

    /** Returns a copy whose URL points to the fully downloaded archive while retaining the remote catalogue path. */
    public RemoteRestFile withDownloadedArchive(final java.nio.file.Path archive)
            throws java.net.MalformedURLException {

        return new RemoteRestFile(getPath(), description, archive.toUri().toURL(), isDirectory, typeDescription,
                parentFile);
    }

    /** Reports the directory status supplied by the remote catalogue rather than the local filesystem. */
    @Override
    public boolean isDirectory() {

        return isDirectory;
    }

    /** Treats catalogue entries as present so Swing can display them without checking the local disk. */
    @Override
    public boolean exists() {

        return true;
    }

    /** Marks remote catalogue entries as readable to the chooser even though they are not local files. */
    @Override
    public boolean canRead() {

        return true;
    }

    /** Keeps the remote filesystem read-only so chooser actions cannot attempt to modify catalogue entries. */
    @Override
    public boolean canWrite() {

        return false;
    }

    /** Returns the virtual parent directory when one exists, falling back to the inherited path calculation at root. */
    @Override
    public String getParent() {

        return (parentFile != null) ? parentFile.getPath() : super.getParent();
    }

    /** Returns the catalogue parent object so navigation stays within the virtual remote filesystem. */
    @Override
    public File getParentFile() {

        return parentFile;
    }

    /** Sorts remote entries by their human-readable descriptions instead of their URL-like virtual paths. */
    @Override
    public int compareTo(final File file) {

        if (file instanceof RemoteRestFile remoteRestFile) {
            return this.description.compareToIgnoreCase(remoteRestFile.getDescription());
        }
        return super.compareTo(file);
    }

}
