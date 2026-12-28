package gui;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/**
 * Verifies the pure availability rules extracted from {@link MicrodriveDialog} so the cartridge
 * action states (right-click menu and visible buttons) can be checked without constructing a Swing
 * dialog or an emulator (audit finding 10). The flag order is new, open, eject, save, save-as.
 */
class MicrodriveDialogActionAvailabilityTest {

    /** Without a selected row there is nothing to act on, whatever the drive state claims. */
    @Test
    @DisplayName("No selection disables every action")
    void noSelection_disablesEveryAction() {

        assertArrayEquals(new boolean[]{false, false, false, false, false},
                MicrodriveDialog.actionAvailability(false, false, null));
        assertArrayEquals(new boolean[]{false, false, false, false, false},
                MicrodriveDialog.actionAvailability(false, true, "cartridge.mdr"));
    }

    /** A cartridge that was never saved to disk can only be ejected or saved under a new name. */
    @Test
    @DisplayName("Inserted cartridge without filename allows eject and save as only")
    void insertedCartridgeWithoutFilename_allowsEjectAndSaveAsOnly() {

        assertArrayEquals(new boolean[]{false, false, true, false, true},
                MicrodriveDialog.actionAvailability(true, true, null));
    }

    /** The read-only ".mdr" image (any case) cannot be saved back over its source, but can be
     * ejected or saved under a different name. */
    @Test
    @DisplayName("Read only mdr cartridge cannot be saved back over its source")
    void readOnlyMdrCartridge_cannotBeSavedBackOverItsSource() {

        assertArrayEquals(new boolean[]{false, false, true, false, true},
                MicrodriveDialog.actionAvailability(true, true, "cartridge.mdr"));
        assertArrayEquals(new boolean[]{false, false, true, false, true},
                MicrodriveDialog.actionAvailability(true, true, "CARTRIDGE.MDR"));
    }

    /** A named, writable cartridge can be saved back over its file and saved under a new name. */
    @Test
    @DisplayName("Named cartridge can be saved and saved as")
    void namedCartridge_canBeSavedAndSavedAs() {

        assertArrayEquals(new boolean[]{false, false, true, true, true},
                MicrodriveDialog.actionAvailability(true, true, "cartridge.mdv"));
        assertArrayEquals(new boolean[]{false, false, true, true, true},
                MicrodriveDialog.actionAvailability(true, true, "cartridge"));
    }

    /** An empty drive accepts a new cartridge or an open one, and has nothing to eject or save. */
    @Test
    @DisplayName("Empty drive allows new and open only")
    void emptyDrive_allowsNewAndOpenOnly() {

        assertArrayEquals(new boolean[]{true, true, false, false, false},
                MicrodriveDialog.actionAvailability(true, false, null));
    }
}