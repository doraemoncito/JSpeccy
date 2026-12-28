package gui;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.awt.GridBagConstraints;
import java.awt.GridBagLayout;
import java.awt.GridLayout;
import java.awt.image.BufferedImage;
import javax.swing.BorderFactory;
import javax.swing.BoxLayout;
import javax.swing.JCheckBox;
import javax.swing.JButton;
import javax.swing.JComponent;
import javax.swing.JLabel;
import javax.swing.JMenuBar;
import javax.swing.JPanel;
import javax.swing.JSlider;
import javax.swing.JToolBar;
import javax.swing.SwingUtilities;
import javax.swing.UIManager;
import javax.swing.border.CompoundBorder;
import javax.swing.border.EmptyBorder;
import javax.swing.border.EtchedBorder;
import javax.swing.border.TitledBorder;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/**
 * Verifies the layout constants and the headless-safe Swing helpers used by
 * {@code JSpeccy.polishUi} and the dialog constructors. Only components that can be constructed
 * without a display are used, so the whole class runs headlessly.
 */
class UiLayoutTest {

    @Test
    @DisplayName("Gaps are positive and ordered")
    void gapsArePositiveAndOrdered() {
        assertTrue(UiLayout.SMALL_GAP > 0);
        assertTrue(UiLayout.MEDIUM_GAP > UiLayout.SMALL_GAP);
        assertTrue(UiLayout.LARGE_GAP > UiLayout.MEDIUM_GAP);
        assertTrue(UiLayout.DIALOG_MARGIN > 0);
        assertTrue(UiLayout.SCREEN_MARGIN > 0);
        assertTrue(UiLayout.BAR_VERTICAL_PADDING >= 0);
    }

    @Test
    @DisplayName("Group toolbar inserts one separator after each anchor")
    void groupToolbarInsertsOneSeparatorAfterEachAnchor() {
        JToolBar toolbar = new JToolBar();
        JButton open = new JButton("open");
        JButton pause = new JButton("pause");
        JButton fast = new JButton("fast");
        JButton mute = new JButton("mute");
        toolbar.add(open);
        toolbar.add(pause);
        toolbar.add(fast);
        toolbar.add(mute);

        UiLayout.groupToolbar(toolbar, open, fast);

        // open | --- | pause fast | --- | mute
        assertEquals(6, toolbar.getComponentCount());
        assertSame(open, toolbar.getComponent(0));
        assertTrue(toolbar.getComponent(1) instanceof JToolBar.Separator);
        assertSame(pause, toolbar.getComponent(2));
        assertSame(fast, toolbar.getComponent(3));
        assertTrue(toolbar.getComponent(4) instanceof JToolBar.Separator);
        assertSame(mute, toolbar.getComponent(5));
    }

    @Test
    @DisplayName("Group toolbar processes anchors regardless of insertion order")
    void groupToolbarProcessesAnchorsRegardlessOfInsertionOrder() {
        JToolBar toolbar = new JToolBar();
        JComponent first = new JPanel();
        JComponent second = new JPanel();
        JComponent third = new JPanel();
        toolbar.add(first);
        toolbar.add(second);
        toolbar.add(third);

        // Anchors given in display order even though the last one is processed first.
        UiLayout.groupToolbar(toolbar, first, second, third);

        assertEquals(6, toolbar.getComponentCount());
        assertSame(first, toolbar.getComponent(0));
        assertTrue(toolbar.getComponent(1) instanceof JToolBar.Separator);
        assertSame(second, toolbar.getComponent(2));
        assertTrue(toolbar.getComponent(3) instanceof JToolBar.Separator);
        assertSame(third, toolbar.getComponent(4));
        assertTrue(toolbar.getComponent(5) instanceof JToolBar.Separator);
    }

    @Test
    @DisplayName("Group toolbar skips anchors that are not in toolbar")
    void groupToolbarSkipsAnchorsThatAreNotInToolbar() {
        JToolBar toolbar = new JToolBar();
        JButton only = new JButton("only");
        toolbar.add(only);
        JButton stranger = new JButton("stranger");

        UiLayout.groupToolbar(toolbar, stranger);

        assertEquals(1, toolbar.getComponentCount());
        assertSame(only, toolbar.getComponent(0));
    }

    @Test
    @DisplayName("Pad toolbar adds uniform horizontal and vertical padding")
    void padToolbarAddsUniformHorizontalAndVerticalPadding() {
        JToolBar toolbar = new JToolBar();
        UiLayout.padToolbar(toolbar);

        EmptyBorder border = (EmptyBorder) toolbar.getBorder();
        java.awt.Insets insets = border.getBorderInsets(toolbar);
        assertEquals(UiLayout.BAR_VERTICAL_PADDING, insets.top);
        assertEquals(UiLayout.SMALL_GAP, insets.left);
        assertEquals(UiLayout.BAR_VERTICAL_PADDING, insets.bottom);
        assertEquals(UiLayout.SMALL_GAP, insets.right);
    }

    @Test
    @DisplayName("Menu and toolbar match panel background across theme changes")
    void menuAndToolbarMatchPanelBackgroundAcrossThemeChanges() throws Exception {
        SwingUtilities.invokeAndWait(() -> {
            var original = UIManager.getLookAndFeel();
            try {
                JMenuBar menu = new JMenuBar();
                JToolBar toolbar = new JToolBar();
                JPanel content = new JPanel();
                JPanel root = new JPanel(new GridLayout(3, 1));
                root.add(menu);
                root.add(toolbar);
                root.add(content);
                root.setSize(240, 120);
                for (boolean dark : new boolean[] {false, true, false}) {
                    UIManager.setLookAndFeel(ThemeResolver.lookAndFeelClassName(dark));
                    SwingUtilities.updateComponentTreeUI(root);
                    UiLayout.matchMenuSurfaces(menu, toolbar);
                    root.doLayout();
                    BufferedImage image = new BufferedImage(240, 120, BufferedImage.TYPE_INT_ARGB);
                    var graphics = image.createGraphics();
                    try {
                        root.printAll(graphics);
                    } finally {
                        graphics.dispose();
                    }
                    assertEquals(content.getBackground(), menu.getBackground());
                    assertEquals(content.getBackground(), toolbar.getBackground());
                    assertEquals(image.getRGB(220, 100), image.getRGB(220, 20));
                    assertEquals(image.getRGB(220, 100), image.getRGB(220, 60));
                }
            } catch (Exception ex) {
                throw new AssertionError(ex);
            } finally {
                try {
                    UIManager.setLookAndFeel(original);
                } catch (Exception ex) {
                    throw new AssertionError(ex);
                }
            }
        });
    }

    @Test
    @DisplayName("Pad status panel keeps the existing border and adds padding")
    void padStatusPanelKeepsTheExistingBorderAndAddsPadding() {
        JPanel statusBar = new JPanel();
        statusBar.setLayout(new BoxLayout(statusBar, BoxLayout.LINE_AXIS));
        EtchedBorder etched = new EtchedBorder();
        statusBar.setBorder(etched);
        java.awt.Insets etchedInsets = etched.getBorderInsets(statusBar);

        UiLayout.padStatusPanel(statusBar);

        assertTrue(statusBar.getBorder() instanceof CompoundBorder);
        // CompoundBorder hides its children, so verify the composition through the total insets:
        // existing border + padding.
        java.awt.Insets total = statusBar.getBorder().getBorderInsets(statusBar);
        assertEquals(etchedInsets.top + UiLayout.BAR_VERTICAL_PADDING, total.top);
        assertEquals(etchedInsets.left + UiLayout.SMALL_GAP, total.left);
        assertEquals(etchedInsets.bottom + UiLayout.BAR_VERTICAL_PADDING, total.bottom);
        assertEquals(etchedInsets.right + UiLayout.SMALL_GAP, total.right);
    }

    @Test
    @DisplayName("Pad status panel works without an existing border")
    void padStatusPanelWorksWithoutAnExistingBorder() {
        JPanel statusBar = new JPanel();
        statusBar.setBorder(null);
        assertNull(statusBar.getBorder());

        UiLayout.padStatusPanel(statusBar);

        assertTrue(statusBar.getBorder() instanceof CompoundBorder);
        java.awt.Insets total = statusBar.getBorder().getBorderInsets(statusBar);
        assertEquals(UiLayout.BAR_VERTICAL_PADDING, total.top);
        assertEquals(UiLayout.SMALL_GAP, total.left);
        assertEquals(UiLayout.BAR_VERTICAL_PADDING, total.bottom);
        assertEquals(UiLayout.SMALL_GAP, total.right);
    }

    @Test
    @DisplayName("Pad label keeps the existing border and adds padding")
    void padLabelKeepsTheExistingBorderAndAddsPadding() {
        JLabel label = new JLabel("48K");
        EtchedBorder bevel = new EtchedBorder();
        label.setBorder(bevel);
        java.awt.Insets bevelInsets = bevel.getBorderInsets(label);

        UiLayout.padLabel(label);

        assertTrue(label.getBorder() instanceof CompoundBorder);
        java.awt.Insets total = label.getBorder().getBorderInsets(label);
        assertEquals(bevelInsets.top + 1, total.top);
        assertEquals(bevelInsets.left + UiLayout.SMALL_GAP, total.left);
        assertEquals(bevelInsets.bottom + 1, total.bottom);
        assertEquals(bevelInsets.right + UiLayout.SMALL_GAP, total.right);
    }

    @Test
    @DisplayName("Pad dialog content applies the uniform dialog margin")
    void padDialogContentAppliesTheUniformDialogMargin() {
        JPanel content = new JPanel();
        UiLayout.padDialogContent(content);

        EmptyBorder border = (EmptyBorder) content.getBorder();
        java.awt.Insets insets = border.getBorderInsets(content);
        assertEquals(UiLayout.DIALOG_MARGIN, insets.top);
        assertEquals(UiLayout.DIALOG_MARGIN, insets.left);
        assertEquals(UiLayout.DIALOG_MARGIN, insets.bottom);
        assertEquals(UiLayout.DIALOG_MARGIN, insets.right);
    }

    @Test
    @DisplayName("Screen margin wraps the screen in a centered margin panel")
    void screenMarginWrapsTheScreenInACenteredMarginPanel() {
        JPanel screen = new JPanel();
        screen.setPreferredSize(new java.awt.Dimension(768, 576));

        JPanel wrapper = UiLayout.screenMargin(screen);

        assertEquals(1, wrapper.getComponentCount());
        assertSame(screen, wrapper.getComponent(0));
        // Audit finding 25: the screen is centered (not corner-pinned) so a resized frame keeps
        // it in the middle of the extra space.
        GridBagLayout layout = (GridBagLayout) wrapper.getLayout();
        GridBagConstraints constraints = layout.getConstraints(screen);
        assertEquals(0, constraints.gridx);
        assertEquals(0, constraints.gridy);
        assertEquals(GridBagConstraints.CENTER, constraints.anchor);
        assertEquals(GridBagConstraints.NONE, constraints.fill);
        EmptyBorder border = (EmptyBorder) wrapper.getBorder();
        java.awt.Insets insets = border.getBorderInsets(wrapper);
        assertEquals(UiLayout.SCREEN_MARGIN, insets.top);
        assertEquals(UiLayout.SCREEN_MARGIN, insets.left);
        assertEquals(UiLayout.SCREEN_MARGIN, insets.bottom);
        assertEquals(UiLayout.SCREEN_MARGIN, insets.right);
    }

    @Test
    @DisplayName("Apply toolbar accessible names derives names from tooltips")
    void applyToolbarAccessibleNamesDerivesNamesFromTooltips() {
        JToolBar toolbar = new JToolBar();
        JButton named = new JButton();
        named.getAccessibleContext().setAccessibleName("Existing name");
        named.setToolTipText("Tooltip");
        JButton fromTooltip = new JButton();
        fromTooltip.setToolTipText("Open snapshot");
        JButton withoutTooltip = new JButton();
        toolbar.add(named);
        toolbar.add(fromTooltip);
        toolbar.add(withoutTooltip);
        toolbar.addSeparator();

        UiLayout.applyToolbarAccessibleNames(toolbar);

        assertEquals("Existing name", named.getAccessibleContext().getAccessibleName());
        assertEquals("Open snapshot", fromTooltip.getAccessibleContext().getAccessibleName());
        // The default accessible name is the empty string; it must stay untouched without tooltip.
        assertTrue(withoutTooltip.getAccessibleContext().getAccessibleName().isBlank());
    }

    @Test
    @DisplayName("Stack vertically arranges one section per row with uniform gaps")
    void stackVerticallyArrangesOneSectionPerRowWithUniformGaps() {
        JPanel panel = new JPanel();
        JPanel first = new JPanel();
        JPanel second = new JPanel();
        JPanel third = new JPanel();
        // Pre-existing children must be replaced, not merged.
        panel.add(first);
        panel.add(second);

        UiLayout.stackVertically(panel, first, second, third);

        GridBagLayout layout = (GridBagLayout) panel.getLayout();
        assertEquals(3, panel.getComponentCount());
        assertSame(first, panel.getComponent(0));
        assertSame(second, panel.getComponent(1));
        assertSame(third, panel.getComponent(2));
        for (int index = 0; index < 3; index++) {
            GridBagConstraints constraints = layout.getConstraints(panel.getComponent(index));
            assertEquals(0, constraints.gridx);
            assertEquals(index, constraints.gridy);
            assertEquals(1, constraints.weightx);
            assertEquals(0, constraints.weighty);
            assertEquals(GridBagConstraints.HORIZONTAL, constraints.fill);
            assertEquals(index == 0 ? 0 : UiLayout.MEDIUM_GAP, constraints.insets.top);
            assertEquals(0, constraints.insets.left);
            assertEquals(0, constraints.insets.bottom);
            assertEquals(0, constraints.insets.right);
        }
    }

    @Test
    @DisplayName("Stack vertically without sections leaves an empty grid bag layout")
    void stackVerticallyWithoutSectionsLeavesAnEmptyGridBagLayout() {
        JPanel panel = new JPanel();
        panel.add(new JPanel());

        UiLayout.stackVertically(panel);

        assertTrue(panel.getLayout() instanceof GridBagLayout);
        assertEquals(0, panel.getComponentCount());
    }

    @Test
    @DisplayName("Stack horizontally arranges equal width columns with uniform gaps")
    void stackHorizontallyArrangesEqualWidthColumnsWithUniformGaps() {
        JPanel panel = new JPanel();
        JPanel left = new JPanel();
        JPanel right = new JPanel();

        UiLayout.stackHorizontally(panel, left, right);

        GridBagLayout layout = (GridBagLayout) panel.getLayout();
        assertEquals(2, panel.getComponentCount());
        for (int index = 0; index < 2; index++) {
            GridBagConstraints constraints = layout.getConstraints(panel.getComponent(index));
            assertEquals(index, constraints.gridx);
            assertEquals(0, constraints.gridy);
            assertEquals(1, constraints.weightx);
            assertEquals(1, constraints.weighty);
            assertEquals(GridBagConstraints.BOTH, constraints.fill);
            assertEquals(index == 0 ? 0 : UiLayout.MEDIUM_GAP, constraints.insets.left);
            assertEquals(0, constraints.insets.top);
            assertEquals(0, constraints.insets.bottom);
            assertEquals(0, constraints.insets.right);
        }
    }

    @Test
    @DisplayName("Row keeps natural width except for the stretching last part")
    void rowKeepsNaturalWidthExceptForTheStretchingLastPart() {
        JPanel panel = new JPanel();
        JLabel label = new JLabel("Label:");
        JSlider slider = new JSlider();

        UiLayout.row(panel, label, slider);

        GridBagLayout layout = (GridBagLayout) panel.getLayout();
        assertEquals(2, panel.getComponentCount());
        GridBagConstraints labelConstraints = layout.getConstraints(label);
        assertEquals(0, labelConstraints.gridx);
        assertEquals(0, labelConstraints.gridy);
        assertEquals(0, labelConstraints.weightx);
        assertEquals(GridBagConstraints.NONE, labelConstraints.fill);
        assertEquals(GridBagConstraints.WEST, labelConstraints.anchor);
        assertEquals(0, labelConstraints.insets.left);
        GridBagConstraints sliderConstraints = layout.getConstraints(slider);
        assertEquals(1, sliderConstraints.gridx);
        assertEquals(0, sliderConstraints.gridy);
        assertEquals(1, sliderConstraints.weightx);
        assertEquals(GridBagConstraints.HORIZONTAL, sliderConstraints.fill);
        assertEquals(UiLayout.SMALL_GAP, sliderConstraints.insets.left);
    }

    @Test
    @DisplayName("Row with a single part makes it stretch")
    void rowWithASinglePartMakesItStretch() {
        JPanel panel = new JPanel();
        JSlider slider = new JSlider();

        UiLayout.row(panel, slider);

        GridBagLayout layout = (GridBagLayout) panel.getLayout();
        GridBagConstraints constraints = layout.getConstraints(slider);
        assertEquals(0, constraints.gridx);
        assertEquals(1, constraints.weightx);
        assertEquals(GridBagConstraints.HORIZONTAL, constraints.fill);
    }

    @Test
    @DisplayName("Labeled row pairs a label with a stretching control")
    void labeledRowPairsALabelWithAStretchingControl() {
        JButton control = new JButton("Go");

        JPanel row = UiLayout.labeledRow("Label:", control);

        assertEquals(2, row.getComponentCount());
        JLabel label = assertInstanceOf(JLabel.class, row.getComponent(0));
        assertEquals("Label:", label.getText());
        assertSame(control, row.getComponent(1));

        GridBagLayout layout = (GridBagLayout) row.getLayout();
        GridBagConstraints labelConstraints = layout.getConstraints(label);
        assertEquals(0, labelConstraints.gridx);
        assertEquals(0, labelConstraints.weightx);
        GridBagConstraints controlConstraints = layout.getConstraints(control);
        assertEquals(1, controlConstraints.gridx);
        assertEquals(1, controlConstraints.weightx);
        assertEquals(GridBagConstraints.HORIZONTAL, controlConstraints.fill);
    }

    @Test
    @DisplayName("Pad section preserves an existing border and adds padding")
    void padSectionPreservesAnExistingBorderAndAddsPadding() {
        JPanel section = new JPanel();
        TitledBorder titled = BorderFactory.createTitledBorder("Section");
        section.setBorder(titled);
        java.awt.Insets titledInsets = titled.getBorderInsets(section);

        UiLayout.padSection(section);

        assertTrue(section.getBorder() instanceof CompoundBorder);
        // CompoundBorder hides its children, so verify the composition through the total insets.
        java.awt.Insets total = section.getBorder().getBorderInsets(section);
        assertEquals(titledInsets.top + UiLayout.SMALL_GAP, total.top);
        assertEquals(titledInsets.left + UiLayout.SMALL_GAP, total.left);
        assertEquals(titledInsets.bottom + UiLayout.SMALL_GAP, total.bottom);
        assertEquals(titledInsets.right + UiLayout.SMALL_GAP, total.right);
    }

    @Test
    @DisplayName("Flatten section borders keeps titles and removes nested three dimensional frames")
    void flattenSectionBordersKeepsTitlesAndRemovesNestedThreeDimensionalFrames() {
        JPanel root = new JPanel();
        TitledBorder title = BorderFactory.createTitledBorder("Audio");
        root.setBorder(title);
        JPanel child = new JPanel();
        child.setBorder(BorderFactory.createEtchedBorder());
        JButton button = new JButton("Play");
        var buttonBorder = button.getBorder();
        child.add(button);
        root.add(child);

        UiLayout.flattenSectionBorders(root);

        assertSame(title, root.getBorder());
        assertEquals("Audio", title.getTitle());
        assertInstanceOf(EmptyBorder.class, title.getBorder());
        assertInstanceOf(EmptyBorder.class, child.getBorder());
        assertSame(buttonBorder, button.getBorder());
    }

    @Test
    @DisplayName("Pad section works without an existing border")
    void padSectionWorksWithoutAnExistingBorder() {
        JPanel section = new JPanel();

        UiLayout.padSection(section);

        assertTrue(section.getBorder() instanceof CompoundBorder);
        java.awt.Insets total = section.getBorder().getBorderInsets(section);
        assertEquals(UiLayout.SMALL_GAP, total.top);
        assertEquals(UiLayout.SMALL_GAP, total.left);
        assertEquals(UiLayout.SMALL_GAP, total.bottom);
        assertEquals(UiLayout.SMALL_GAP, total.right);
    }

    @Test
    @DisplayName("Pad sections pads nested panels but not leaf controls")
    void padSectionsPadsNestedPanelsButNotLeafControls() {
        JPanel tab = new JPanel();
        JPanel section = new JPanel();
        JPanel inner = new JPanel();
        JLabel leaf = new JLabel();
        JCheckBox checkbox = new JCheckBox();
        var leafBorder = leaf.getBorder();
        var checkboxBorder = checkbox.getBorder();
        tab.add(section);
        section.add(inner);
        section.add(leaf);
        section.add(checkbox);

        UiLayout.padSections(tab);

        assertTrue(tab.getBorder() instanceof CompoundBorder);
        assertTrue(section.getBorder() instanceof CompoundBorder);
        assertTrue(inner.getBorder() instanceof CompoundBorder);
        // Leaf controls are never padded; their initial borders depend on the active L&F.
        assertSame(leafBorder, leaf.getBorder());
        assertSame(checkboxBorder, checkbox.getBorder());
    }

    @Test
    @DisplayName("Pad helpers do not depend on a realized peer")
    void padHelpersDoNotDependOnARealizedPeer() {
        // The helpers must work before any component is shown; with no pre-existing border the
        // compound border contributes exactly the padding insets.
        JLabel label = new JLabel();
        UiLayout.padLabel(label);
        assertTrue(label.getBorder() instanceof CompoundBorder);
        java.awt.Insets total = label.getBorder().getBorderInsets(label);
        assertEquals(1, total.top);
        assertEquals(UiLayout.SMALL_GAP, total.left);
        assertEquals(1, total.bottom);
        assertEquals(UiLayout.SMALL_GAP, total.right);
    }
}