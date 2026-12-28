package gui;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertSame;

import java.io.File;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/**
 * Regression tests for audit finding 21 in {@link LoadSaveMemoryDialog}: the ".bin" extension is
 * appended only when saving, and never when loading, so browsing to an existing file with another
 * extension no longer redirects to a non-existent ".bin" path. Pure file-name logic extracted from
 * the browse handler, so no Swing dialog needs to be constructed.
 */
class LoadSaveMemoryDialogFileResolutionTest {

    @Test
    @DisplayName("Save mode appends the bin extension when missing")
    void saveModeAppendsTheBinExtensionWhenMissing() {
        File selected = new File("/tmp/snapshot");

        File resolved = LoadSaveMemoryDialog.resolveBrowsedFile(selected, true);

        assertEquals("/tmp/snapshot.bin", resolved.getPath());
    }

    @Test
    @DisplayName("Save mode keeps an existing bin extension untouched")
    void saveModeKeepsAnExistingBinExtensionUntouched() {
        File selected = new File("/tmp/screen.bin");

        assertSame(selected, LoadSaveMemoryDialog.resolveBrowsedFile(selected, true));
    }

    @Test
    @DisplayName("Save mode treats the extension case insensitively")
    void saveModeTreatsTheExtensionCaseInsensitively() {
        File selected = new File("/tmp/SCREEN.BIN");

        assertSame(selected, LoadSaveMemoryDialog.resolveBrowsedFile(selected, true));
    }

    @Test
    @DisplayName("Load mode never appends an extension")
    void loadModeNeverAppendsAnExtension() {
        File selected = new File("/tmp/dump.dat");

        assertSame(selected, LoadSaveMemoryDialog.resolveBrowsedFile(selected, false));
    }

    @Test
    @DisplayName("Null selection passes through")
    void nullSelectionPassesThrough() {
        assertNull(LoadSaveMemoryDialog.resolveBrowsedFile(null, true));
        assertNull(LoadSaveMemoryDialog.resolveBrowsedFile(null, false));
    }
}