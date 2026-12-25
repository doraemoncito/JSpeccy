package gui;

import com.formdev.flatlaf.util.UIScale;
import java.awt.Font;
import java.awt.GridBagConstraints;
import java.awt.GridBagLayout;
import java.awt.Insets;
import java.awt.Dimension;
import java.awt.Rectangle;
import javax.swing.BorderFactory;
import javax.swing.JComponent;
import javax.swing.JLabel;
import javax.swing.JPanel;
import javax.swing.JTextArea;
import javax.swing.Scrollable;

/** A top-aligned settings form with a shared label column and content-sized controls. */
final class SettingsPage extends JPanel implements Scrollable {
    private int row;

    SettingsPage(String title) {
        super(new GridBagLayout());
        setBorder(BorderFactory.createEmptyBorder(
                UIScale.scale(16), UIScale.scale(16), UIScale.scale(16), UIScale.scale(16)));
        heading(title);
    }

    void heading(String text) {
        JLabel label = new JLabel(text);
        label.setFont(label.getFont().deriveFont(Font.BOLD));
        addWide(label, row == 0 ? 0 : 20, 0);
    }

    void option(JComponent control) {
        addWide(control, 8, 0);
    }

    void dependent(JComponent control) {
        addWide(control, 8, 20);
    }

    void field(String text, JComponent control) {
        JLabel label = new JLabel(text);
        label.setLabelFor(control);
        GridBagConstraints left = constraints(8, 0);
        left.gridx = 0;
        left.gridy = row;
        left.anchor = GridBagConstraints.BASELINE_LEADING;
        add(label, left);
        GridBagConstraints right = constraints(8, 0);
        right.gridx = 1;
        right.gridy = row++;
        right.weightx = 1;
        right.anchor = GridBagConstraints.BASELINE_LEADING;
        right.insets.left = UIScale.scale(12);
        add(control, right);
    }

    void help(String text) {
        addWide(wrappedText(text), 4, 20);
    }

    static JTextArea wrappedText(String text) {
        JTextArea area = new JTextArea(text.replaceAll("(?i)<br\\s*/?>", " ")
                .replaceAll("<[^>]*>", "").replaceAll("\\s+", " ").strip());
        area.setEditable(false);
        area.setLineWrap(true);
        area.setWrapStyleWord(true);
        area.setOpaque(false);
        area.setFont(javax.swing.UIManager.getFont("Label.font"));
        area.setForeground(javax.swing.UIManager.getColor("Label.foreground"));
        area.setColumns(25);
        return area;
    }

    void finish() {
        GridBagConstraints filler = constraints(0, 0);
        filler.gridy = row;
        filler.gridwidth = 2;
        filler.weighty = 1;
        add(new JPanel(), filler);
    }

    @Override
    public Dimension getPreferredScrollableViewportSize() {
        return getPreferredSize();
    }

    @Override
    public int getScrollableUnitIncrement(Rectangle visible, int orientation, int direction) {
        return UIScale.scale(16);
    }

    @Override
    public int getScrollableBlockIncrement(Rectangle visible, int orientation, int direction) {
        return Math.max(UIScale.scale(16), visible.height - UIScale.scale(16));
    }

    @Override
    public boolean getScrollableTracksViewportWidth() {
        return getParent() == null || getParent().getWidth() >= getMinimumSize().width;
    }

    @Override
    public boolean getScrollableTracksViewportHeight() {
        return getParent() != null && getPreferredSize().height < getParent().getHeight();
    }

    private void addWide(JComponent component, int gap, int indent) {
        GridBagConstraints constraints = constraints(gap, indent);
        constraints.gridy = row++;
        constraints.gridwidth = 2;
        constraints.weightx = 1;
        constraints.fill = GridBagConstraints.HORIZONTAL;
        add(component, constraints);
    }

    private static GridBagConstraints constraints(int gap, int indent) {
        GridBagConstraints constraints = new GridBagConstraints();
        constraints.anchor = GridBagConstraints.LINE_START;
        constraints.insets = new Insets(UIScale.scale(gap), UIScale.scale(indent), 0, 0);
        return constraints;
    }
}
