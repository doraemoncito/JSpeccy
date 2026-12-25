package gui.remote;

import javax.swing.AbstractListModel;
import java.io.File;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Stores remote game files in arrival order and announces additions without replacing existing rows.
 * Keeping earlier entries intact lets a Swing list retain its selection and viewport while pages arrive.
 */
final class RemoteGameListModel extends AbstractListModel<RemoteRestFile> {

    private final List<RemoteRestFile> files = new ArrayList<>();
    private final Set<String> filePaths = new HashSet<>();

    /** Returns the number of remote files currently visible in the picker. */
    @Override
    public int getSize() {

        return files.size();
    }

    /** Returns the file at the requested list position without changing the model. */
    @Override
    public RemoteRestFile getElementAt(final int index) {

        return files.get(index);
    }

    /** Adds files from a received page, emitting one addition event for new paths and no reset event. */
    void addFiles(final List<RemoteRestFile> newFiles) {

        int firstAdded = files.size();
        for (RemoteRestFile file : newFiles) {
            if (filePaths.add(file.getPath())) {
                files.add(file);
            }
        }

        if (files.size() > firstAdded) {
            fireIntervalAdded(this, firstAdded, files.size() - 1);
        }
    }

    /** Replaces the visible rows when the user changes folders or file-type filters. */
    void replaceFiles(final List<RemoteRestFile> replacement) {

        if (!files.isEmpty()) {
            int lastRemoved = files.size() - 1;
            files.clear();
            filePaths.clear();
            fireIntervalRemoved(this, 0, lastRemoved);
        }
        addFiles(replacement);
    }

    /** Finds the row for a file by path so equivalent entries from separate pages remain identifiable. */
    int indexOf(final File file) {

        for (int index = 0; index < files.size(); index++) {
            if (files.get(index).getPath().equals(file.getPath())) {
                return index;
            }
        }
        return -1;
    }
}