package gui;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;

import java.io.InputStream;
import java.util.List;
import java.util.Properties;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/**
 * Guards the localized strings introduced by the UI-safety pass (destructive-action confirmations,
 * overwrite confirmations, visible save/load error reporting, remote-download progress and the
 * address-format toggle). Every key the new dialogs read
 * must exist and be non-blank in all six supported locales, otherwise the dialogs would throw
 * {@link java.util.MissingResourceException} at runtime; keys consumed through
 * {@code String.format} must carry the placeholders the call sites pass.
 *
 * <p>Each bundle file is loaded directly instead of through {@code ResourceBundle.getBundle},
 * whose parent-chain fallback would let a locale-specific file silently miss a key (same approach
 * as {@code FullScreenControllerTest#fullScreenItemIsLocalizedInAllSixBundles}).
 */
class UxSafetyStringsTest {

    /** Bundle files of the six supported locales, default first. */
    private static final String[] BUNDLE_FILES = {"Bundle.properties", "Bundle_es.properties",
            "Bundle_ca.properties", "Bundle_it.properties", "Bundle_eo.properties",
            "Bundle_va.properties"};

    /** Keys added for the safety pass, grouped by dialog workflow. */
    private static final List<String> SAFETY_KEYS = List.of(
            // Hardware-model change confirmation (JSpeccy.selectHardwareModel).
            "MODEL_CHANGE_TITLE", "MODEL_CHANGE_WARNING",
            // Hibernate-save failure recovery options (JSpeccy.offerHibernateSaveRecovery).
            "HIBERNATE_RETRY_OPTION", "HIBERNATE_EXIT_WITHOUT_SAVING_OPTION",
            "HIBERNATE_CANCEL_OPTION", "HIBERNATE_SAVE_FAILED_DETAIL",
            // SZX tape-options dialog: explicit Save/Cancel and consequence tooltips.
            "JSpeccy.saveSzxSaveButton.text", "JSpeccy.saveSzxCancelButton.text",
            "JSpeccy.ignoreRadioButton.tooltip", "JSpeccy.linkedRadioButton.tooltip",
            "JSpeccy.embeddedRadioButton.tooltip",
            // Missing linked tape prompt (JSpeccy.promptMissingLinkedTape).
            "MISSING_LINKED_TAPE", "MISSING_LINKED_TAPE_TITLE",
            // Settings save failure (SettingsDialog).
            "SETTINGS_SAVE_ERROR", "SETTINGS_SAVE_ERROR_TITLE",
            // Binary load/save failures and overwrite confirmation (LoadSaveMemoryDialog).
            "BINARY_OVERWRITE_CONFIRM", "BINARY_OVERWRITE_CONFIRM_TITLE",
            "SAVE_BINARY_ERROR", "SAVE_BINARY_ERROR_TITLE",
            "LOAD_BINARY_NOT_FOUND", "LOAD_BINARY_ERROR", "LOAD_BINARY_ERROR_TITLE",
            // Cartridge save failures (MicrodriveDialog).
            "SAVE_CARTRIDGE_ERROR", "SAVE_CARTRIDGE_AS_ERROR", "SAVE_CARTRIDGE_ERROR_TITLE",
            // Remote download overwrite confirmation (RemoteSnapshotChooser).
            "JSpeccy.remoteOverwriteMessage.text", "JSpeccy.remoteOverwriteTitle.text",
            // Remote download progress dialog (RemoteSnapshotChooser.startDownload).
            "JSpeccy.remoteDownloadingTitle.text", "JSpeccy.remoteDownloadingMessage.text",
            "JSpeccy.remoteDownloadingCancelButton.text",
            // Address-format toggle (MemoryBrowserDialog.updateAddressFormatButtonText).
            "MemoryBrowserDialog.addressFormatHexLabel.txt",
            "MemoryBrowserDialog.addressFormatDecimalLabel.txt",
            // Localized remote game browser (audit findings 16/17: chooser states, catalogue metadata).
            "RemoteSnapshotChooser.titleLabel.txt", "RemoteSnapshotChooser.filtersLabel.txt",
            "RemoteSnapshotChooser.directoryLabel.txt", "RemoteSnapshotChooser.typeLabel.txt",
            "RemoteSnapshotChooser.filenameLabel.txt", "RemoteSnapshotChooser.availableGamesLabel.txt",
            "RemoteSnapshotChooser.openButton.text", "RemoteSnapshotChooser.cancelButton.text",
            "RemoteSnapshotChooser.retryButton.text", "RemoteSnapshotChooser.noMatch.text",
            "RemoteSnapshotChooser.loadError.text", "RemoteSnapshotChooser.loadErrorTitle.text",
            "RemoteSnapshotChooser.downloadError.text", "RemoteSnapshotChooser.downloadErrorTitle.text",
            "LoadingDotsIndicator.loadingStatus.text",
            "RemoteRestFileSystemView.metadataFileName.txt",
            "RemoteRestFileSystemView.metadataMachine.txt",
            "RemoteRestFileSystemView.metadataReleaseDate.txt",
            "RemoteRestFileSystemView.metadataGenre.txt",
            "RemoteRestFileSystemView.metadataAuthors.txt",
            "RemoteRestFileSystemView.metadataPublishers.txt",
            "RemoteRestFileSystemView.metadataSupplementalLanguages.txt",
            "RemoteRestFileSystemView.metadataFileType.txt",
            "RemoteRestFileSystemView.metadataOrigin.txt",
            "RemoteRestFileSystemView.metadataEncoding.txt",
            "RemoteRestFileSystemView.metadataComments.txt",
            "JSpeccy.openRemoteSnapshot.text",
            // Honest theme option label (audit finding 15: system appearance cannot be detected).
            "JSpeccy.themeSystem.text",
            // Settings persistence hint (audit finding 18: SettingsDialog live-apply semantics).
            "SettingsDialog.settingsHint.text",
            // Item-specific confirmations (audit finding 19: JSpeccy quit/reset/clear-tape).
            "QUIT_CONFIRM", "RESET_SPECTRUM_CONFIRM", "HARD_RESET_CONFIRM", "CLEAR_TAPE_CONFIRM",
            // Tape creation with a save chooser (audit finding 20: JSpeccy.createTapeMediaMenu).
            "JSpeccy.createTapeTitle.text", "JSpeccy.createTapeOverwriteConfirm.text",
            "JSpeccy.createTapeOverwriteTitle.text", "CREATE_TAPE_ERROR",
            // Binary dialog: zero-size validation (audit finding 21: LoadSaveMemoryDialog).
            "SIZE_BINARY_ZERO", "SIZE_BINARY_ZERO_TITLE",
            // State-aware toggle tooltips (audit finding 23: JSpeccy toolbar toggles).
            "JSpeccy.pauseToggleButton.tooltipPause", "JSpeccy.pauseToggleButton.tooltipResume",
            "JSpeccy.fastEmulationToggleButton.tooltipOff", "JSpeccy.fastEmulationToggleButton.tooltipOn",
            "JSpeccy.doubleSizeToggleButton.tooltipOff", "JSpeccy.doubleSizeToggleButton.tooltipOn",
            "JSpeccy.silenceSoundToggleButton.tooltipUnmute", "JSpeccy.silenceSoundToggleButton.tooltipMute",
            // Tape jargon help (audit finding 23: SettingsDialog traps and sampling options).
            "SettingsDialog.enableLoadTraps.tooltip", "SettingsDialog.flashLoad.tooltip",
            "SettingsDialog.acceleratedLoad.tooltip", "SettingsDialog.enableSaveTraps.tooltip",
            "SettingsDialog.lowSampling.tooltip", "SettingsDialog.highSampling.tooltip",
            // Accessible textual keyboard help (audit finding 24: JSpeccy keyboardHelper dialog).
            "JSpeccy.keyboardHelperText.text");

    /** Keys whose values are formatted with {@code String.format} and their argument counts. */
    private static final List<String[]> FORMATTED_KEYS = List.of(
            new String[]{"HIBERNATE_SAVE_FAILED_DETAIL", "1"},
            new String[]{"MISSING_LINKED_TAPE", "1"},
            new String[]{"SETTINGS_SAVE_ERROR", "2"},
            new String[]{"SAVE_CARTRIDGE_AS_ERROR", "1"},
            new String[]{"JSpeccy.remoteOverwriteMessage.text", "1"},
            new String[]{"BINARY_OVERWRITE_CONFIRM", "1"},
            new String[]{"SAVE_BINARY_ERROR", "2"},
            new String[]{"LOAD_BINARY_NOT_FOUND", "1"},
            new String[]{"LOAD_BINARY_ERROR", "2"},
            new String[]{"JSpeccy.remoteDownloadingMessage.text", "1"},
            new String[]{"RemoteSnapshotChooser.downloadError.text", "1"},
            new String[]{"JSpeccy.createTapeOverwriteConfirm.text", "1"},
            new String[]{"CREATE_TAPE_ERROR", "1"},
            // Tape/recent-file errors now name the affected file (audit finding 22).
            new String[]{"LOAD_TAPE_ERROR", "1"},
            new String[]{"RECENT_FILE_ERROR", "1"});

    private static Properties loadBundle(String fileName) throws Exception {
        String resource = "gui/" + fileName;
        Properties properties = new Properties();
        try (InputStream input = UxSafetyStringsTest.class.getClassLoader()
                .getResourceAsStream(resource)) {
            assertNotNull(input, () -> "missing bundle file " + resource);
            properties.load(input);
        }
        return properties;
    }

    @Test
    @DisplayName("Safety keys exist non blank in all six bundles")
    void safetyKeysExistNonBlankInAllSixBundles() throws Exception {
        for (String fileName : BUNDLE_FILES) {
            Properties properties = loadBundle(fileName);
            for (String key : SAFETY_KEYS) {
                String value = properties.getProperty(key);
                assertNotNull(value, () -> key + " missing in " + fileName);
                assertFalse(value.isBlank(), () -> key + " must not be blank in " + fileName);
            }
        }
    }

    @Test
    @DisplayName("Formatted safety keys carry the expected placeholders")
    void formattedSafetyKeysCarryTheExpectedPlaceholders() throws Exception {
        for (String fileName : BUNDLE_FILES) {
            Properties properties = loadBundle(fileName);
            for (String[] entry : FORMATTED_KEYS) {
                String key = entry[0];
                int expected = Integer.parseInt(entry[1]);
                String value = properties.getProperty(key);
                int actual = value.split("%s", -1).length - 1;
                assertEquals(expected, actual,
                        () -> key + " in " + fileName + " must contain " + expected
                                + " %s placeholders");
            }
        }
    }
}
