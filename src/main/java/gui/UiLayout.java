package gui;

import java.awt.BorderLayout;
import java.awt.Component;
import java.awt.Container;
import java.awt.GridBagConstraints;
import java.awt.GridBagLayout;
import java.awt.Insets;
import javax.swing.AbstractButton;
import javax.swing.BorderFactory;
import javax.swing.JComponent;
import javax.swing.JLabel;
import javax.swing.JMenuBar;
import javax.swing.JPanel;
import javax.swing.JToolBar;
import javax.swing.UIManager;
import javax.swing.border.Border;
import javax.swing.border.BevelBorder;
import javax.swing.border.EtchedBorder;
import javax.swing.border.TitledBorder;

/**
 * Shared layout constants and small Swing helpers that keep the main window and the dialogs
 * visually consistent after the FlatLaf modernization.
 *
 * <p>The NetBeans-generated {@code initComponents()} code stays the single source of truth for
 * component structure; the tweaks here are layered on top of it (after construction) so the
 * {@code .form} files and the generated code never drift. Every helper only touches purely visual
 * properties (borders, separators, accessible names) &mdash; no behaviour, capabilities or
 * emulator wiring is affected.
 *
 * <p>All helpers are static and only use components that can be constructed without a display,
 * so they are unit-testable headlessly (see {@code UiLayoutTest}).
 */
public final class UiLayout {

    /** Small gap used between tightly related elements (separator insets, compact labels). */
    public static final int SMALL_GAP = 6;

    /** Medium gap used between groups of elements (toolbar padding, status-bar padding). */
    public static final int MEDIUM_GAP = 10;

    /** Large gap used for roomy separations (dialog content margins are a step below this). */
    public static final int LARGE_GAP = 16;

    /** Uniform margin applied around the content of every dialog. */
    public static final int DIALOG_MARGIN = 12;

    /** Breathing room kept around the emulator screen instead of edge-to-edge rendering. */
    public static final int SCREEN_MARGIN = 8;

    /** Vertical padding added inside the toolbar and the status bar. */
    public static final int BAR_VERTICAL_PADDING = 2;

    private UiLayout() {
        // Static utility.
    }

    /**
     * Inserts a {@link JToolBar.Separator} right after each anchor component, grouping the
     * toolbar buttons into logical clusters. Anchors are processed from right to left so earlier
     * insertions never shift the indexes of the remaining anchors; anchors that are not part of
     * the toolbar are silently skipped.
     *
     * @param toolbar the toolbar to group
     * @param anchors components that must be followed by a separator, in display order
     */
    public static void groupToolbar(JToolBar toolbar, JComponent... anchors) {
        for (int index = anchors.length - 1; index >= 0; index--) {
            int location = toolbar.getComponentIndex(anchors[index]);
            if (location >= 0) {
                toolbar.add(new JToolBar.Separator(), location + 1);
            }
        }
    }

    /**
     * Adds uniform horizontal breathing room and a small vertical padding around a toolbar, so
     * its buttons no longer sit flush against the window edges.
     *
     * @param toolbar the toolbar to pad
     */
    public static void padToolbar(JToolBar toolbar) {
        toolbar.setBorder(BorderFactory.createEmptyBorder(
                BAR_VERTICAL_PADDING, SMALL_GAP, BAR_VERTICAL_PADDING, SMALL_GAP));
    }

    /** Keeps the menu and toolbar on the same surface as the surrounding panels. */
    public static void matchMenuSurfaces(JMenuBar menuBar, JToolBar toolbar) {
        java.awt.Color background = UIManager.getColor("Panel.background");
        if (background != null) {
            menuBar.setBackground(background);
            toolbar.setBackground(background);
        }
    }

    /**
     * Wraps the status bar's existing border (typically the etched separator against the screen)
     * in a compound border that adds uniform padding, giving the model/microdrive/tape/speed
     * indicators comfortable room.
     *
     * @param statusBar the status bar panel to pad
     */
    public static void padStatusPanel(JPanel statusBar) {
        statusBar.setBorder(BorderFactory.createCompoundBorder(
                existingBorderOrEmpty(statusBar.getBorder()),
                BorderFactory.createEmptyBorder(
                        BAR_VERTICAL_PADDING, SMALL_GAP, BAR_VERTICAL_PADDING, SMALL_GAP)));
    }

    /**
     * Adds horizontal padding to a status-bar label while preserving its current border (for
     * example the model badge's bevel). Icon-only labels with fixed sizes are intentionally not
     * padded, because the fixed box would clip the icon.
     *
     * @param label the label to pad
     */
    public static void padLabel(JLabel label) {
        label.setBorder(BorderFactory.createCompoundBorder(
                existingBorderOrEmpty(label.getBorder()),
                BorderFactory.createEmptyBorder(1, SMALL_GAP, 1, SMALL_GAP)));
    }

    /**
     * Applies the uniform dialog content margin. Meant to be called on a dialog's content pane or
     * on the form panel that is embedded into a dialog, right after construction.
     *
     * @param content the component whose content needs the standard margin
     */
    public static void padDialogContent(JComponent content) {
        content.setBorder(BorderFactory.createEmptyBorder(
                DIALOG_MARGIN, DIALOG_MARGIN, DIALOG_MARGIN, DIALOG_MARGIN));
    }

    /**
     * Replaces the container's layout with a clean vertical stack: one section per row, each
     * stretched to the full width, with a {@link #MEDIUM_GAP} gap between consecutive rows.
     * Previous children are removed; component state and listeners are untouched.
     *
     * @param panel    the container to re-stack
     * @param sections the sections, in display order
     */
    public static void stackVertically(Container panel, JComponent... sections) {
        stack(panel, false, sections);
    }

    /**
     * Replaces the container's layout with a clean horizontal split: one section per column of
     * equal width, each stretched to the full height, with a {@link #MEDIUM_GAP} gap between
     * consecutive columns. Previous children are removed; component state and listeners are
     * untouched.
     *
     * @param panel    the container to split
     * @param sections the columns, in display order
     */
    public static void stackHorizontally(Container panel, JComponent... sections) {
        stack(panel, true, sections);
    }

    private static void stack(Container panel, boolean horizontal, JComponent... sections) {
        panel.removeAll();
        panel.setLayout(new GridBagLayout());
        for (int index = 0; index < sections.length; index++) {
            // A fresh constraints object per component: GridBagLayout stores the reference.
            GridBagConstraints constraints = new GridBagConstraints();
            constraints.gridx = horizontal ? index : 0;
            constraints.gridy = horizontal ? 0 : index;
            constraints.weightx = 1;
            constraints.weighty = horizontal ? 1 : 0;
            constraints.fill = horizontal ? GridBagConstraints.BOTH : GridBagConstraints.HORIZONTAL;
            int gap = index > 0 ? MEDIUM_GAP : 0;
            constraints.insets = horizontal
                    ? new Insets(0, gap, 0, 0)
                    : new Insets(gap, 0, 0, 0);
            panel.add(sections[index], constraints);
        }
    }

    /**
     * Lays out the given parts as a single horizontal form row: every part keeps its natural size
     * except the last one, which stretches to fill the remaining width, with a {@link #SMALL_GAP}
     * gap between parts and left anchoring. Ideal for "label + control" rows where the control
     * (slider, spinner, combo box) should fill the row. Previous children are removed.
     *
     * @param panel the container to arrange
     * @param parts the parts, in display order; the last one stretches
     */
    public static void row(Container panel, JComponent... parts) {
        panel.removeAll();
        panel.setLayout(new GridBagLayout());
        for (int index = 0; index < parts.length; index++) {
            boolean stretch = index == parts.length - 1;
            GridBagConstraints constraints = new GridBagConstraints();
            constraints.gridx = index;
            constraints.gridy = 0;
            constraints.weightx = stretch ? 1 : 0;
            constraints.weighty = 0;
            constraints.fill = stretch ? GridBagConstraints.HORIZONTAL : GridBagConstraints.NONE;
            constraints.anchor = GridBagConstraints.WEST;
            constraints.insets = new Insets(0, index > 0 ? SMALL_GAP : 0, 0, 0);
            panel.add(parts[index], constraints);
        }
    }

    /**
     * Builds a single "label + control" row, the IntelliJ settings style for simple options: a
     * plain label at its natural width followed by the control, which stretches to fill the
     * remaining width. The label becomes the control's accessible label source. Turning a group
     * box that framed a lone option into such a row removes the noisy frame while keeping every
     * localized string, tooltip and listener intact.
     *
     * @param labelText the row label text
     * @param control   the control described by the label; it stretches to fill the row
     * @return a new panel laid out as the row
     */
    public static JPanel labeledRow(String labelText, JComponent control) {
        JPanel rowPanel = new JPanel();
        JLabel label = new JLabel(labelText);
        label.setLabelFor(control);
        row(rowPanel, label, control);
        return rowPanel;
    }

    /**
     * Adds a small uniform padding inside a section's existing border (typically a
     * {@code TitledBorder}), so its content no longer sits flush against the section frame. The
     * existing border is preserved.
     *
     * @param section the section panel to pad
     */
    public static void padSection(JComponent section) {
        section.setBorder(BorderFactory.createCompoundBorder(
                existingBorderOrEmpty(section.getBorder()),
                BorderFactory.createEmptyBorder(SMALL_GAP, SMALL_GAP, SMALL_GAP, SMALL_GAP)));
    }

    /** Removes decorative 3D frames while preserving section titles and panel hierarchy. */
    public static void flattenSectionBorders(JPanel panel) {
        Border border = panel.getBorder();
        if (border instanceof TitledBorder titled) {
            titled.setBorder(BorderFactory.createEmptyBorder());
        } else if (border instanceof EtchedBorder || border instanceof BevelBorder) {
            Insets insets = border.getBorderInsets(panel);
            panel.setBorder(BorderFactory.createEmptyBorder(
                    insets.top, insets.left, insets.bottom, insets.right));
        }
        for (Component child : panel.getComponents()) {
            if (child instanceof JPanel section) {
                flattenSectionBorders(section);
            }
        }
    }

    /**
     * Pads the given container and, recursively, every nested {@link JPanel} section inside it,
     * leaving leaf controls (buttons, labels, sliders, spinners, combo boxes) untouched. Gives
     * every section of a dialog a uniform interior margin.
     *
     * @param container the container whose sections should be padded
     */
    public static void padSections(JComponent container) {
        padSection(container);
        for (Component child : container.getComponents()) {
            if (child instanceof JPanel section) {
                padSections(section);
            }
        }
    }

    /**
     * Wraps a component (typically the emulator screen) in a panel that keeps a uniform margin
     * around it instead of rendering edge-to-edge. The wrapper propagates the child's preferred
     * size, so {@code pack()} on the enclosing frame keeps working across zoom changes, and centers
     * the child so a resized frame (audit finding 25) leaves the screen centered in the extra
     * space instead of pinned to a corner.
     *
     * @param screen the component to surround with breathing room
     * @return a new panel containing {@code screen} centered inside its margin
     */
    public static JPanel screenMargin(JComponent screen) {
        JPanel panel = new JPanel(new GridBagLayout());
        panel.setBorder(BorderFactory.createEmptyBorder(
                SCREEN_MARGIN, SCREEN_MARGIN, SCREEN_MARGIN, SCREEN_MARGIN));
        GridBagConstraints constraints = new GridBagConstraints();
        constraints.gridx = 0;
        constraints.gridy = 0;
        constraints.anchor = GridBagConstraints.CENTER;
        constraints.fill = GridBagConstraints.NONE;
        panel.add(screen, constraints);
        return panel;
    }

    /**
     * Gives every icon-only toolbar button an accessible name derived from its tooltip, improving
     * keyboard and screen-reader navigation. Buttons that already have an accessible name, or
     * that carry no tooltip, are left untouched.
     *
     * @param toolbar the toolbar whose buttons should be named
     */
    public static void applyToolbarAccessibleNames(JToolBar toolbar) {
        for (Component component : toolbar.getComponents()) {
            if (component instanceof AbstractButton button
                    && button.getToolTipText() != null) {
                String existingName = button.getAccessibleContext().getAccessibleName();
                if (existingName == null || existingName.isBlank()) {
                    button.getAccessibleContext().setAccessibleName(button.getToolTipText());
                }
            }
        }
    }

    private static Border existingBorderOrEmpty(Border border) {
        return border == null ? BorderFactory.createEmptyBorder() : border;
    }
}