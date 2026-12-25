package gui.remote;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

/** Verifies name filtering against the remote filename and its visible catalogue description. */
class RemoteSnapshotChooserTest {

    /** Matches filename and display-title fragments without depending on letter case. */
    @Test
    void matchesFileName_ignoresCaseAndSearchesFilenameAndDescription() {

        RemoteRestFile remoteFile = new RemoteRestFile(
                "/games/Elite.tap", "Elite, Tape version", null, false, "Tape (TAP)", null);

        assertTrue(RemoteSnapshotChooser.matchesFileName(remoteFile, "ELITE.TAP"));
        assertTrue(RemoteSnapshotChooser.matchesFileName(remoteFile, "tape version"));
        assertFalse(RemoteSnapshotChooser.matchesFileName(remoteFile, "spectrum"));
    }

    /** Treats an empty or whitespace-only query as no filename restriction. */
    @Test
    void matchesFileName_emptyQueryAcceptsEveryFile() {

        RemoteRestFile remoteFile = new RemoteRestFile(
                "/games/Elite.tap", "Elite", null, false, "Tape (TAP)", null);

        assertTrue(RemoteSnapshotChooser.matchesFileName(remoteFile, "  "));
    }

    /** Confirms the dedicated download filter is labelled as requested and accepts TZX archive entries only. */
    @Test
    void perfectTapeFileFilter_matchesTzxFiles() {

        RemoteRestFile tzxFile = new RemoteRestFile(
                "/games/PerfectTape.tzx.zip", "Perfect Tape", null, false, "Perfect tape (TZX)", null);
        RemoteRestFile tapFile = new RemoteRestFile(
                "/games/StandardTape.tap.zip", "Standard Tape", null, false, "Tape (TAP)", null);

        assertEquals("Perfect Tape File (*.tzx)", RemoteSnapshotChooser.PERFECT_TAPE_FILE_FILTER.getDescription());
        assertTrue(RemoteSnapshotChooser.PERFECT_TAPE_FILE_FILTER.accept(tzxFile));
        assertFalse(RemoteSnapshotChooser.PERFECT_TAPE_FILE_FILTER.accept(tapFile));
    }
}