package gui.remote;

import java.util.Locale;
import java.util.ResourceBundle;
import javax.swing.JLabel;
import javax.swing.SwingConstants;
import javax.swing.Timer;

/** Displays a centered loading message whose trailing dots animate while a remote list is empty. */
final class LoadingDotsIndicator extends JLabel {

    private static final int ANIMATION_INTERVAL_MILLIS = 400;

    private final Timer animationTimer = new Timer(ANIMATION_INTERVAL_MILLIS, event -> advanceDots());
    private int dotCount;

    /** Creates the hidden, centered label used as the remote picker's loading card. */
    LoadingDotsIndicator() {

        super("", SwingConstants.CENTER);
        animationTimer.setRepeats(true);
    }

    /** Starts the dot cycle when loading begins and clears the message when loading finishes. */
    void setLoading(final boolean loading) {

        if (loading) {
            if (!animationTimer.isRunning()) {
                dotCount = 1;
                updateMessage();
                animationTimer.start();
            }
        }
        else {
            animationTimer.stop();
            dotCount = 0;
            setText("");
        }
    }

    /** Reports whether the Swing timer is actively animating the loading message. */
    boolean isAnimating() {

        return animationTimer.isRunning();
    }

    /** Advances the displayed suffix through one, two, and three dots before repeating. */
    void advanceDots() {

        dotCount = dotCount % 3 + 1;
        updateMessage();
    }

    /** Updates the label from the current dot count without changing its centered alignment. */
    private void updateMessage() {

        String status = ResourceBundle.getBundle("gui/Bundle", Locale.getDefault())
                .getString("LoadingDotsIndicator.loadingStatus.text");
        setText(status + ".".repeat(dotCount));
    }
}