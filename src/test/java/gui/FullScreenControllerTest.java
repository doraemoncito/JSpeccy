package gui;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.awt.Rectangle;
import java.io.InputStream;
import java.util.Properties;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/**
 * Verifies the headless-testable full-screen state machine used by {@code JSpeccy}: the
 * enter/exit transitions, the single-use saved window state and the defensive copying of the
 * frame bounds. The frame interaction itself (undecorate, bounds, key bindings) is Swing-bound
 * and stays exempt, per the established practice. The bundle-presence check guards the new
 * "Full screen" menu item across all six supported locales.
 */
class FullScreenControllerTest {

    private static FullScreenController.WindowState windowState() {
        return new FullScreenController.WindowState(
                new Rectangle(100, 50, 640, 480), 0, false, true);
    }

    @Test
    @DisplayName("Starts out of full screen")
    void startsOutOfFullScreen() {
        FullScreenController controller = new FullScreenController();
        assertFalse(controller.isFullScreen());
        assertNull(controller.endFullScreen());
    }

    @Test
    @DisplayName("Begin full screen remembers the window state")
    void beginFullScreenRemembersTheWindowState() {
        FullScreenController controller = new FullScreenController();
        FullScreenController.WindowState state = windowState();

        assertTrue(controller.beginFullScreen(state));
        assertTrue(controller.isFullScreen());
    }

    @Test
    @DisplayName("End full screen returns and consumes the saved state")
    void endFullScreenReturnsAndConsumesTheSavedState() {
        FullScreenController controller = new FullScreenController();
        FullScreenController.WindowState state = windowState();
        controller.beginFullScreen(state);

        FullScreenController.WindowState restored = controller.endFullScreen();

        assertNotNull(restored);
        assertEquals(state, restored);
        assertFalse(controller.isFullScreen());
        // The state is consumed: a second exit is a no-op.
        assertNull(controller.endFullScreen());
    }

    @Test
    @DisplayName("Begin full screen twice keeps the original window state")
    void beginFullScreenTwiceKeepsTheOriginalWindowState() {
        FullScreenController controller = new FullScreenController();
        FullScreenController.WindowState original = windowState();
        controller.beginFullScreen(original);

        // A second enter (e.g. a double F11) must not overwrite the windowed geometry.
        FullScreenController.WindowState fullScreenGeometry =
                new FullScreenController.WindowState(new Rectangle(0, 0, 1920, 1080), 0, true, false);
        assertFalse(controller.beginFullScreen(fullScreenGeometry));

        FullScreenController.WindowState restored = controller.endFullScreen();
        assertEquals(original, restored);
    }

    @Test
    @DisplayName("End full screen without entering returns null")
    void endFullScreenWithoutEnteringReturnsNull() {
        FullScreenController controller = new FullScreenController();
        assertNull(controller.endFullScreen());
        assertFalse(controller.isFullScreen());
    }

    @Test
    @DisplayName("Toggle cycle restores the same state")
    void toggleCycleRestoresTheSameState() {
        FullScreenController controller = new FullScreenController();
        FullScreenController.WindowState state = windowState();

        assertTrue(controller.beginFullScreen(state));
        FullScreenController.WindowState restored = controller.endFullScreen();
        assertTrue(controller.beginFullScreen(state));
        FullScreenController.WindowState restoredAgain = controller.endFullScreen();

        assertEquals(restored, restoredAgain);
        assertEquals(state, restoredAgain);
    }

    @Test
    @DisplayName("Begin full screen rejects null state")
    void beginFullScreenRejectsNullState() {
        FullScreenController controller = new FullScreenController();
        assertThrows(NullPointerException.class, () -> controller.beginFullScreen(null));
        assertFalse(controller.isFullScreen());
    }

    @Test
    @DisplayName("Window state copies the bounds defensively")
    void windowStateCopiesTheBoundsDefensively() {
        Rectangle bounds = new Rectangle(10, 20, 30, 40);
        FullScreenController.WindowState state = new FullScreenController.WindowState(
                bounds, 6, true, false);

        bounds.setSize(999, 999);

        assertEquals(new Rectangle(10, 20, 30, 40), state.bounds());
        assertEquals(6, state.extendedState());
        assertTrue(state.undecorated());
        assertFalse(state.resizable());
    }

    @Test
    @DisplayName("Window state allows null bounds")
    void windowStateAllowsNullBounds() {
        FullScreenController.WindowState state =
                new FullScreenController.WindowState(null, 0, false, true);
        assertNull(state.bounds());
    }

    @Test
    @DisplayName("Full screen item is localized in all six bundles")
    void fullScreenItemIsLocalizedInAllSixBundles() throws Exception {
        // Each bundle file is loaded directly instead of through ResourceBundle.getBundle, whose
        // parent-chain fallback would let a locale-specific file silently miss the key.
        String[] bundleFiles = {"Bundle.properties", "Bundle_es.properties", "Bundle_ca.properties",
                "Bundle_it.properties", "Bundle_eo.properties", "Bundle_va.properties"};
        for (String fileName : bundleFiles) {
            String resource = "gui/" + fileName;
            Properties properties = new Properties();
            try (InputStream input = getClass().getClassLoader().getResourceAsStream(resource)) {
                assertNotNull(input, () -> "missing bundle file " + resource);
                properties.load(input);
            }
            String text = properties.getProperty("JSpeccy.fullScreenItem.text");
            assertNotNull(text, () -> "JSpeccy.fullScreenItem.text missing in " + fileName);
            assertFalse(text.isBlank(), () -> "full-screen label must not be blank in " + fileName);
        }
    }
}