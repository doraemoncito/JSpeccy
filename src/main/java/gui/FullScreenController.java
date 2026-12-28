package gui;

import java.awt.Rectangle;
import java.util.Objects;

/**
 * Headless-testable state machine that remembers the normal (windowed) state of the main frame so
 * full-screen mode can be entered and left without losing the user's window geometry.
 *
 * <p>The controller itself never touches Swing: {@code JSpeccy} captures a {@link WindowState} from
 * the frame before entering full screen, hands it to {@link #beginFullScreen(WindowState)}, and
 * applies the state returned by {@link #endFullScreen()} when leaving. That split keeps the
 * toggle logic (enter/exit transitions, double-enter protection, single-use restore) unit-testable
 * without a display, while the frame interaction stays in the Swing layer.
 */
public final class FullScreenController {

    /**
     * Snapshot of the frame properties needed to restore the windowed state exactly: the frame
     * bounds, the extended state (normal/maximised flags), whether the frame was undecorated and
     * whether it was resizable.
     *
     * @param bounds        the frame bounds before entering full screen (defensively copied)
     * @param extendedState the frame extended state flags before entering full screen
     * @param undecorated   whether the frame was undecorated before entering full screen
     * @param resizable     whether the frame was resizable before entering full screen
     */
    public record WindowState(Rectangle bounds, int extendedState, boolean undecorated,
                              boolean resizable) {

        public WindowState {
            bounds = bounds == null ? null : new Rectangle(bounds);
        }
    }

    private WindowState savedState;
    private boolean fullScreen;

    /** Whether the application is currently in full-screen mode. */
    public synchronized boolean isFullScreen() {
        return fullScreen;
    }

    /**
     * Enters full-screen mode, remembering {@code state} so it can be restored later. Entering
     * twice in a row is a no-op so the original windowed state is never overwritten by the
     * full-screen geometry.
     *
     * @param state the frame state captured before entering full screen
     * @return {@code true} if full-screen mode was entered, {@code false} if it was already active
     */
    public synchronized boolean beginFullScreen(WindowState state) {
        Objects.requireNonNull(state, "state");
        if (fullScreen) {
            return false;
        }
        savedState = state;
        fullScreen = true;
        return true;
    }

    /**
     * Leaves full-screen mode and consumes the remembered state.
     *
     * @return the state to restore, or {@code null} if full-screen mode was not active or no state
     *         was saved
     */
    public synchronized WindowState endFullScreen() {
        if (!fullScreen) {
            return null;
        }
        fullScreen = false;
        WindowState state = savedState;
        savedState = null;
        return state;
    }
}