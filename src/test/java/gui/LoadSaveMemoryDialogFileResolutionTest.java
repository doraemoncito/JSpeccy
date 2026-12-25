package gui;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertSame;

import java.io.File;
import org.junit.jupiter.api.Test;

/**
 * Regression tests for audit finding 21 in {@link LoadSaveMemoryDialog}: the ".bin" extension is
 * appended only when saving, and never when loading, so browsing to an existing file with another
 * extension no longer redirects to a non-existent ".bin" path. Pure file-name logic extracted from
 * the browse handler, so no Swing dialog needs to be constructed.
 */
class LoadSaveMemoryDialogFileResolutionTest {

    @Test
    void saveModeAppendsTheBinExtensionWhenMissing() {
        File selected = new File("/tmp/snapshot");

        File resolved = LoadSaveMemoryDialog.resolveBrowsedFile(selected, true);

        assertEquals("/tmp/snapshot.bin", resolved.getPath());
    }

    @Test
    void saveModeKeepsAnExistingBinExtensionUntouched() {
        File selected = new File("/tmp/screen.bin");

        assertSame(selected, LoadSaveMemoryDialog.resolveBrowsedFile(selected, true));
    }

    @Test
    void saveModeTreatsTheExtensionCaseInsensitively() {
        File selected = new File("/tmp/SCREEN.BIN");

        assertSame(selected, LoadSaveMemoryDialog.resolveBrowsedFile(selected, true));
    }

    @Test
    void loadModeNeverAppendsAnExtension() {
        File selected = new File("/tmp/dump.dat");

        assertSame(selected, LoadSaveMemoryDialog.resolveBrowsedFile(selected, false));
    }

    @Test
    void nullSelectionPassesThrough() {
        assertNull(LoadSaveMemoryDialog.resolveBrowsedFile(null, true));
        assertNull(LoadSaveMemoryDialog.resolveBrowsedFile(null, false));
    }
}