package gui;

import configuration.JSpeccySettings;
import configuration.ObjectFactory;
import java.awt.Component;
import java.awt.Container;
import java.awt.GridBagLayout;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.ResourceBundle;
import javax.swing.JCheckBox;
import javax.swing.JComboBox;
import javax.swing.JLabel;
import javax.swing.JRadioButton;
import javax.swing.JScrollPane;
import javax.swing.JSpinner;
import javax.swing.JTabbedPane;
import javax.swing.JTextArea;
import javax.swing.JTree;
import javax.swing.SwingUtilities;
import javax.swing.UIManager;
import javax.swing.tree.DefaultMutableTreeNode;
import javax.swing.tree.TreePath;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class SettingsDialogLayoutTest {
    private static JSpeccySettings settings() {
        ObjectFactory factory = new ObjectFactory();
        JSpeccySettings settings = factory.createJSpeccySettings();
        settings.setSpectrumSettings(factory.createSpectrumType());
        settings.setMemorySettings(factory.createMemoryType());
        settings.setTapeSettings(factory.createTapeSettingsType());
        settings.setKeyboardJoystickSettings(factory.createKeyboardJoystickType());
        settings.setAY8912Settings(factory.createAY8912Type());
        settings.setInterface1Settings(factory.createInterface1Type());
        settings.setEmulatorSettings(factory.createEmulatorSettingsType());
        return settings;
    }

    private static <T> List<T> children(Container root, Class<T> type) {
        List<T> found = new ArrayList<>();
        for (Component child : root.getComponents()) {
            if (type.isInstance(child)) {
                found.add(type.cast(child));
            }
            if (child instanceof Container container) {
                found.addAll(children(container, type));
            }
        }
        return found;
    }

    private static Object field(SettingsDialog dialog, String name) throws Exception {
        var field = SettingsDialog.class.getDeclaredField(name);
        field.setAccessible(true);
        return field.get(dialog);
    }

    private static void refresh(SettingsDialog dialog) throws Exception {
        var method = SettingsDialog.class.getDeclaredMethod("updateUserSettings");
        method.setAccessible(true);
        method.invoke(dialog);
    }

    @Test
    @DisplayName("Sidebar replaces tabs and all thirty settings remain accessible")
    void sidebarReplacesTabsAndAllThirtySettingsRemainAccessible() {
        SettingsDialog dialog = new SettingsDialog(settings());
        assertTrue(children(dialog, JTabbedPane.class).isEmpty());
        assertEquals(1, children(dialog, JTree.class).size());
        List<SettingsPage> pages = children(dialog, SettingsPage.class);
        assertEquals(9, pages.size());
        assertEquals(20, children(dialog, JCheckBox.class).size());
        assertEquals(5, children(dialog, JComboBox.class).size());
        assertEquals(3, children(dialog, JSpinner.class).size());
        assertEquals(4, children(dialog, JRadioButton.class).size());
        for (SettingsPage page : pages) {
            assertInstanceOf(GridBagLayout.class, page.getLayout());
            assertInstanceOf(javax.swing.JViewport.class, page.getParent());
            page.getParent().setSize(1000, 500);
            assertTrue(page.getScrollableTracksViewportWidth());
        }
        JTree tree = children(dialog, JTree.class).getFirst();
        DefaultMutableTreeNode root = (DefaultMutableTreeNode) tree.getModel().getRoot();
        assertEquals(7, root.getChildCount());
        DefaultMutableTreeNode expansions = (DefaultMutableTreeNode) root.getLastChild();
        assertEquals(3, expansions.getChildCount());
        var leaves = root.depthFirstEnumeration();
        while (leaves.hasMoreElements()) {
            DefaultMutableTreeNode node = (DefaultMutableTreeNode) leaves.nextElement();
            if (node.isLeaf()) {
                tree.setSelectionPath(new TreePath(node.getPath()));
                long visible = children(dialog, JScrollPane.class).stream()
                        .filter(scroll -> scroll.getViewport().getView() instanceof SettingsPage)
                        .filter(Component::isVisible).count();
                assertEquals(1, visible, node.toString());
            }
        }
    }

    @Test
    @DisplayName("Replacement controls load and write existing settings and keep ranges")
    void replacementControlsLoadAndWriteExistingSettingsAndKeepRanges() throws Exception {
        JSpeccySettings settings = settings();
        settings.getSpectrumSettings().setFramesInt(7);
        settings.getSpectrumSettings().setZoom(4);
        settings.getSpectrumSettings().setZoomed(false);
        settings.getAY8912Settings().setSoundMode(3);
        settings.getTapeSettings().setHighSamplingFreq(true);
        SettingsDialog dialog = new SettingsDialog(settings);
        refresh(dialog);
        JSpinner speed = (JSpinner) field(dialog, "speedSpinner");
        JComboBox<?> zoom = (JComboBox<?>) field(dialog, "zoomChoice");
        JComboBox<?> audio = (JComboBox<?>) field(dialog, "audioModeChoice");
        JComboBox<?> recording = (JComboBox<?>) field(dialog, "recordingChoice");
        assertEquals(7, speed.getValue());
        assertEquals(2, zoom.getSelectedIndex());
        assertFalse(zoom.isEnabled());
        assertEquals(3, audio.getSelectedIndex());
        assertEquals(1, recording.getSelectedIndex());
        speed.setValue(10);
        zoom.setSelectedIndex(0);
        audio.setSelectedIndex(1);
        recording.setSelectedIndex(0);
        assertEquals(10, settings.getSpectrumSettings().getFramesInt());
        assertEquals(2, settings.getSpectrumSettings().getZoom());
        assertEquals(1, settings.getAY8912Settings().getSoundMode());
        assertFalse(settings.getTapeSettings().isHighSamplingFreq());
        JCheckBox enableZoom = (JCheckBox) field(dialog, "zoomCheckbox");
        enableZoom.doClick();
        assertTrue(zoom.isEnabled());
        enableZoom.doClick();
        assertEquals(2, settings.getSpectrumSettings().getZoom());
        var speedModel = (javax.swing.SpinnerNumberModel) speed.getModel();
        assertEquals(2, speedModel.getMinimum());
        assertEquals(10, speedModel.getMaximum());
        assertEquals(6, ((JComboBox<?>) field(dialog, "spectrumModel")).getItemCount());
        assertEquals(6, ((JComboBox<?>) field(dialog, "joystick")).getItemCount());
        var drives = (javax.swing.SpinnerNumberModel) ((JSpinner) field(dialog, "numDrivesSpinner")).getModel();
        assertEquals((byte) 1, drives.getMinimum());
        assertEquals((byte) 8, drives.getMaximum());
        var sectors = (javax.swing.SpinnerNumberModel) ((JSpinner) field(dialog, "cartridgeSizeSpinner")).getModel();
        assertEquals(10, sectors.getMinimum());
        assertEquals(253, sectors.getMaximum());
    }

    @Test
    @DisplayName("Forms align labels and use only trailing vertical space")
    void formsAlignLabelsAndUseOnlyTrailingVerticalSpace() {
        SettingsDialog dialog = new SettingsDialog(settings());
        for (SettingsPage page : children(dialog, SettingsPage.class)) {
            GridBagLayout grid = (GridBagLayout) page.getLayout();
            Component[] components = page.getComponents();
            for (int i = 0; i < components.length - 1; i++) {
                var constraints = grid.getConstraints(components[i]);
                assertEquals(0, constraints.weighty);
                if (components[i] instanceof JLabel label && label.getLabelFor() != null) {
                    assertEquals(0, constraints.gridx);
                    var control = grid.getConstraints(label.getLabelFor());
                    assertEquals(1, control.gridx);
                    assertEquals(constraints.gridy, control.gridy);
                    assertEquals(java.awt.GridBagConstraints.BASELINE_LEADING, constraints.anchor);
                }
            }
            assertEquals(1, grid.getConstraints(components[components.length - 1]).weighty);
        }
        assertTrue(children(dialog, JTextArea.class).stream()
                .allMatch(area -> area.getLineWrap() && area.getWrapStyleWord() && !area.isEditable()));
    }

    @Test
    @DisplayName("Existing checkboxes retain their bindings and dependencies")
    void existingCheckboxesRetainTheirBindingsAndDependencies() throws Exception {
        JSpeccySettings settings = settings();
        SettingsDialog dialog = new SettingsDialog(settings);
        String[][] bindings = {
                {"confirmActions", "EmulatorSettings", "ConfirmActions"},
                {"autosaveConfigOnExit", "EmulatorSettings", "AutosaveConfigOnExit"},
                {"autoSaveOnExit", "SpectrumSettings", "HibernateMode"},
                {"ULAplus", "SpectrumSettings", "ULAplus"},
                {"zoomCheckbox", "SpectrumSettings", "Zoomed"},
                {"soundMuted", "SpectrumSettings", "MutedSound"},
                {"loadingNoise", "SpectrumSettings", "LoadingNoise"},
                {"hifiSound", "SpectrumSettings", "HifiSound"},
                {"enabledAY48k", "SpectrumSettings", "AYEnabled48K"},
                {"enableLoadTraps", "TapeSettings", "EnableLoadTraps"},
                {"flashLoad", "TapeSettings", "FlashLoad"},
                {"acceleratedLoad", "TapeSettings", "AccelerateLoading"},
                {"autoLoadTape", "TapeSettings", "AutoLoadTape"},
                {"invertedEar", "TapeSettings", "InvertedEar"},
                {"enableSaveTraps", "TapeSettings", "EnableSaveTraps"},
                {"mapPCKeys", "KeyboardJoystickSettings", "MapPCKeys"},
                {"recreatedZX", "KeyboardJoystickSettings", "RecreatedZX"},
                {"multifaceEnabled", "SpectrumSettings", "MultifaceEnabled"},
                {"connectedIF1", "Interface1Settings", "ConnectedIF1"},
                {"lecEnabled", "SpectrumSettings", "LecEnabled"}
        };
        for (String[] binding : bindings) {
            Object section = settings.getClass().getMethod("get" + binding[1]).invoke(settings);
            section.getClass().getMethod("set" + binding[2], boolean.class).invoke(section, true);
        }
        refresh(dialog);
        for (String[] binding : bindings) {
            JCheckBox box = (JCheckBox) field(dialog, binding[0]);
            box.setEnabled(true);
            assertTrue(box.isSelected(), binding[0]);
            box.doClick();
            Object section = settings.getClass().getMethod("get" + binding[1]).invoke(settings);
            assertEquals(false, section.getClass().getMethod("is" + binding[2]).invoke(section), binding[0]);
        }
        JCheckBox flash = (JCheckBox) field(dialog, "flashLoad");
        refresh(dialog);
        assertFalse(flash.isEnabled());
        ((JCheckBox) field(dialog, "enableLoadTraps")).doClick();
        assertTrue(flash.isEnabled());
        ((JRadioButton) field(dialog, "issue2")).doClick();
        assertTrue(settings.getKeyboardJoystickSettings().isIssue2());
        ((JRadioButton) field(dialog, "issue3")).doClick();
        assertFalse(settings.getKeyboardJoystickSettings().isIssue2());
        ((JRadioButton) field(dialog, "multiface128RadioButton")).doClick();
        assertTrue(settings.getSpectrumSettings().isMf128On48K());
        ((JRadioButton) field(dialog, "multifaceOneRadioButton")).doClick();
        assertFalse(settings.getSpectrumSettings().isMf128On48K());
        ((JComboBox<?>) field(dialog, "spectrumModel")).setSelectedIndex(5);
        assertEquals(5, settings.getSpectrumSettings().getDefaultModel());
        ((JComboBox<?>) field(dialog, "joystick")).setSelectedIndex(5);
        assertEquals(5, settings.getKeyboardJoystickSettings().getJoystickModel());
        ((JSpinner) field(dialog, "numDrivesSpinner")).setValue((byte) 3);
        assertEquals(3, settings.getInterface1Settings().getMicrodriveUnits());
        ((JSpinner) field(dialog, "cartridgeSizeSpinner")).setValue(253);
        assertEquals(253, settings.getInterface1Settings().getCartridgeSize());
        java.io.StringWriter xml = new java.io.StringWriter();
        jakarta.xml.bind.JAXB.marshal(settings, xml);
        JSpeccySettings restored = jakarta.xml.bind.JAXB.unmarshal(
                new java.io.StringReader(xml.toString()), JSpeccySettings.class);
        for (String[] binding : bindings) {
            Object before = settings.getClass().getMethod("get" + binding[1]).invoke(settings);
            Object after = restored.getClass().getMethod("get" + binding[1]).invoke(restored);
            assertEquals(before.getClass().getMethod("is" + binding[2]).invoke(before),
                    after.getClass().getMethod("is" + binding[2]).invoke(after), binding[0]);
        }
        assertEquals(5, restored.getSpectrumSettings().getDefaultModel());
        assertEquals(5, restored.getKeyboardJoystickSettings().getJoystickModel());
        assertEquals(3, restored.getInterface1Settings().getMicrodriveUnits());
        assertEquals(253, restored.getInterface1Settings().getCartridgeSize());
    }

    @Test
    @DisplayName("Lec details remain available without dominating the page")
    void lecDetailsRemainAvailableWithoutDominatingThePage() {
        SettingsDialog dialog = new SettingsDialog(settings());
        SettingsPage lec = children(dialog, SettingsPage.class).getLast();
        var details = children(lec, javax.swing.JToggleButton.class).stream()
                .filter(button -> !(button instanceof JCheckBox)).findFirst().orElseThrow();
        JTextArea text = children(lec, JTextArea.class).getLast();
        assertFalse(text.isVisible());
        details.doClick();
        assertTrue(text.isVisible());
        assertTrue(text.getText().contains("CP/M"));
        details.doClick();
        assertFalse(text.isVisible());
    }

    @Test
    @DisplayName("Both themes and all translations construct and render without dropping settings")
    void bothThemesAndAllTranslationsConstructAndRenderWithoutDroppingSettings() throws Exception {
        SwingUtilities.invokeAndWait(() -> {
            Locale originalLocale = Locale.getDefault();
            var originalLaf = UIManager.getLookAndFeel();
            Object originalFont = UIManager.get("defaultFont");
            try {
                for (boolean dark : new boolean[] {false, true}) {
                    UIManager.setLookAndFeel(ThemeResolver.lookAndFeelClassName(dark));
                    for (String locale : new String[] {"en", "es", "ca", "va", "it", "eo"}) {
                        Locale.setDefault(Locale.forLanguageTag(locale));
                        ResourceBundle.clearCache();
                        UIManager.put("defaultFont", new javax.swing.plaf.FontUIResource(
                                new java.awt.Font("Dialog", java.awt.Font.PLAIN, 18)));
                        SettingsDialog dialog = new SettingsDialog(settings());
                        dialog.setSize(720, 520);
                        layoutTree(dialog);
                        assertEquals(9, children(dialog, SettingsPage.class).size());
                        assertEquals(20, children(dialog, JCheckBox.class).size());
                        assertTrue(children(dialog, JCheckBox.class).getFirst().getFont().getSize() >= 18);
                        var image = new java.awt.image.BufferedImage(720, 520,
                                java.awt.image.BufferedImage.TYPE_INT_RGB);
                        var graphics = image.createGraphics();
                        try {
                            JTree tree = children(dialog, JTree.class).getFirst();
                            var nodes = ((DefaultMutableTreeNode) tree.getModel().getRoot())
                                    .depthFirstEnumeration();
                            while (nodes.hasMoreElements()) {
                                var node = (DefaultMutableTreeNode) nodes.nextElement();
                                if (node.isLeaf()) {
                                    tree.setSelectionPath(new TreePath(node.getPath()));
                                    layoutTree(dialog);
                                    layoutTree(dialog);
                                    dialog.printAll(graphics);
                                }
                            }
                        } finally {
                            graphics.dispose();
                        }
                        for (SettingsPage page : children(dialog, SettingsPage.class)) {
                            page.getParent().setSize(300, 240);
                            assertEquals(page.getMinimumSize().width <= 300,
                                    page.getScrollableTracksViewportWidth());
                        }
                    }
                }
            } catch (Exception ex) {
                throw new AssertionError(ex);
            } finally {
                Locale.setDefault(originalLocale);
                ResourceBundle.clearCache();
                UIManager.put("defaultFont", originalFont);
                try {
                    UIManager.setLookAndFeel(originalLaf);
                } catch (Exception ex) {
                    throw new AssertionError(ex);
                }

            }
        });
    }

    private static void layoutTree(Container container) {
        container.doLayout();
        for (Component child : container.getComponents()) {
            if (child instanceof Container nested) {
                layoutTree(nested);
            }
        }
    }
}
