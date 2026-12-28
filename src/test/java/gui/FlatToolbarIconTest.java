package gui;

import java.awt.Color;
import java.awt.image.BufferedImage;
import javax.swing.JButton;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class FlatToolbarIconTest {
    @Test
    @DisplayName("Every symbol renders with the current foreground")
    void everySymbolRendersWithTheCurrentForeground() {
        JButton button = new JButton();
        button.setForeground(Color.MAGENTA);
        for (FlatToolbarIcon.Symbol symbol : FlatToolbarIcon.Symbol.values()) {
            FlatToolbarIcon icon = new FlatToolbarIcon(symbol);
            BufferedImage image = new BufferedImage(icon.getIconWidth(), icon.getIconHeight(),
                    BufferedImage.TYPE_INT_ARGB);
            var graphics = image.createGraphics();
            try {
                icon.paintIcon(button, graphics, 0, 0);
            } finally {
                graphics.dispose();
            }
            boolean painted = false;
            for (int y = 0; y < image.getHeight(); y++) {
                for (int x = 0; x < image.getWidth(); x++) {
                    int pixel = image.getRGB(x, y);
                    if ((pixel >>> 24) != 0) {
                        painted = true;
                        assertNotEquals(0, pixel & 0x00ff00ff, symbol.toString());
                    }
                }
            }
            assertTrue(painted, symbol + " should be visible");
        }
    }
}
