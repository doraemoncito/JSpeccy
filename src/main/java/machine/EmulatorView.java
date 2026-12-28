package machine;

import java.awt.Rectangle;

/**
 * UI-neutral rendering surface used by the emulator core. Implemented by the Swing screen
 * component in the GUI; the headless MCP mode simply leaves no view registered. The core only
 * calls these callbacks from the emulation thread when frame regions change, so implementations
 * that touch UI toolkits are responsible for dispatching to the UI thread.
 *
 * <p>Note for Swing implementors: {@link #invalidate()} deliberately shadows
 * {@link java.awt.Component#invalidate()} with repaint-only semantics — the emulator never
 * changes component layout, it only requests repaints, exactly like the direct
 * {@code JComponent.repaint} calls this interface replaced.
 */
public interface EmulatorView {

    /** Requests a repaint of the given region. */
    void invalidate(Rectangle rect);

    /** Requests a repaint of the whole view. */
    void invalidate();

    /** Current screen zoom factor, used to translate emulation pixels into view pixels. */
    int getZoom();
}