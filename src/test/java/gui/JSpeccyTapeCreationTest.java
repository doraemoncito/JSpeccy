package gui;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * Verifies the tape-creation file preparation that fixes the batch-3a finding-20 defect: a
 * confirmed overwrite must actually replace the existing file, because
 * {@link File#createNewFile()} never truncates or replaces an existing one. The helper is pure
 * file logic extracted from the Swing handler so it can be checked without a dialog or an
 * emulator.
 */
class JSpeccyTapeCreationTest {

    /** A confirmed overwrite removes the old file, so creation yields a fresh empty tape. */
    @Test
    @DisplayName("Confirmed overwrite replaces existing file with empty tape")
    void confirmedOverwrite_replacesExistingFileWithEmptyTape(@TempDir Path directory) throws IOException {

        File target = directory.resolve("cartridge.tzx").toFile();
        Files.write(target.toPath(), "old tape contents".getBytes(StandardCharsets.UTF_8));
        assertTrue(target.exists());
        assertTrue(target.length() > 0);

        assertTrue(JSpeccy.prepareTapeFileForCreation(target, true));
        assertTrue(target.exists());
        // The old contents are gone: the file is now a fresh, empty tape file ready to be inserted.
        assertEquals(0, target.length());
    }

    /** Without a confirmed overwrite an existing file is left untouched and creation reports failure. */
    @Test
    @DisplayName("Unconfirmed overwrite does not touch existing file")
    void unconfirmedOverwrite_doesNotTouchExistingFile(@TempDir Path directory) throws IOException {

        File target = directory.resolve("cartridge.tzx").toFile();
        byte[] original = "keep me".getBytes(StandardCharsets.UTF_8);
        Files.write(target.toPath(), original);

        // createNewFile() returns false for an existing file and never truncates it, so the
        // unconfirmed path neither deletes nor overwrites the file.
        assertFalse(JSpeccy.prepareTapeFileForCreation(target, false));
        assertEquals("keep me", new String(Files.readAllBytes(target.toPath()), StandardCharsets.UTF_8));
    }

    /** A fresh file is created empty when there is nothing to overwrite. */
    @Test
    @DisplayName("Fresh file is created empty")
    void freshFile_isCreatedEmpty(@TempDir Path directory) throws IOException {

        File target = directory.resolve("new.tzx").toFile();
        assertFalse(target.exists());

        assertTrue(JSpeccy.prepareTapeFileForCreation(target, false));
        assertTrue(target.exists());
        assertEquals(0, target.length());
    }
}