package gui;

import com.formdev.flatlaf.util.UIScale;
import java.awt.BasicStroke;
import java.awt.Color;
import java.awt.Component;
import java.awt.Graphics;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.geom.Path2D;
import javax.swing.Icon;
import javax.swing.UIManager;

/** Monochrome toolbar symbols that follow the current look and feel. */
final class FlatToolbarIcon implements Icon {
    enum Symbol {
        OPEN, PAUSE, PLAY, FAST_FORWARD, REWIND, ZOOM_IN, ZOOM_OUT,
        SOUND_ON, SOUND_OFF, RESET, HARD_RESET, RECORD, STOP, EJECT
    }

    private static final int SIZE = 20;
    private final Symbol symbol;

    FlatToolbarIcon(Symbol symbol) {
        this.symbol = symbol;
    }

    @Override
    public int getIconWidth() {
        return UIScale.scale(SIZE);
    }

    @Override
    public int getIconHeight() {
        return UIScale.scale(SIZE);
    }

    @Override
    public void paintIcon(Component component, Graphics graphics, int x, int y) {
        Graphics2D g = (Graphics2D) graphics.create();
        try {
            g.translate(x, y);
            g.scale(getIconWidth() / (double) SIZE, getIconHeight() / (double) SIZE);
            g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
            g.setStroke(new BasicStroke(1.6f, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND));
            Color color = component.isEnabled() ? component.getForeground() : UIManager.getColor("Label.disabledForeground");
            g.setColor(color != null ? color : Color.GRAY);
            switch (symbol) {
                case OPEN -> g.draw(path(2, 5, 7, 5, 9, 7, 18, 7, 16, 16, 3, 16, 2, 5));
                case PAUSE -> {
                    g.drawLine(7, 4, 7, 16);
                    g.drawLine(13, 4, 13, 16);
                }
                case PLAY -> g.draw(path(6, 4, 15, 10, 6, 16, 6, 4));
                case FAST_FORWARD -> {
                    g.draw(path(3, 5, 9, 10, 3, 15, 3, 5));
                    g.draw(path(10, 5, 16, 10, 10, 15, 10, 5));
                }
                case REWIND -> {
                    g.draw(path(17, 5, 11, 10, 17, 15, 17, 5));
                    g.draw(path(10, 5, 4, 10, 10, 15, 10, 5));
                }
                case ZOOM_IN, ZOOM_OUT -> {
                    g.drawOval(3, 3, 10, 10);
                    g.drawLine(12, 12, 17, 17);
                    g.drawLine(6, 8, 10, 8);
                    if (symbol == Symbol.ZOOM_IN) {
                        g.drawLine(8, 6, 8, 10);
                    }
                }
                case SOUND_ON, SOUND_OFF -> {
                    g.draw(path(3, 8, 6, 8, 10, 5, 10, 15, 6, 12, 3, 12, 3, 8));
                    if (symbol == Symbol.SOUND_ON) {
                        g.drawArc(9, 5, 7, 10, -60, 120);
                    } else {
                        g.drawLine(13, 8, 17, 12);
                        g.drawLine(17, 8, 13, 12);
                    }
                }
                case RESET -> {
                    g.drawArc(4, 4, 12, 12, 35, -300);
                    g.draw(path(3, 5, 4, 9, 8, 8));
                }
                case HARD_RESET -> {
                    g.drawArc(4, 4, 12, 12, 50, -280);
                    g.drawLine(10, 3, 10, 10);
                }
                case RECORD -> g.drawOval(5, 5, 10, 10);
                case STOP -> g.drawRect(5, 5, 10, 10);
                case EJECT -> {
                    g.draw(path(4, 12, 10, 5, 16, 12, 4, 12));
                    g.drawLine(4, 15, 16, 15);
                }
            }
        } finally {
            g.dispose();
        }
    }

    private static Path2D path(int... points) {
        Path2D path = new Path2D.Double();
        path.moveTo(points[0], points[1]);
        for (int i = 2; i < points.length; i += 2) {
            path.lineTo(points[i], points[i + 1]);
        }
        return path;
    }
}
