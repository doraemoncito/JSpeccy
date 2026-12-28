package gui.remote;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.ResourceBundle;
import java.util.concurrent.atomic.AtomicReference;
import javax.swing.SwingUtilities;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;

/** Verifies the empty-list loading label cycles its dots and stops cleanly when loading ends. */
class LoadingDotsIndicatorTest {

    /** Checks the visible one-, two-, and three-dot sequence and confirms stopping clears the message. */
    @Test
    @DisplayName("Set loading animates dots and clears when finished")
    void setLoading_animatesDotsAndClearsWhenFinished() throws Exception {

        AtomicReference<List<String>> messages = new AtomicReference<>();
        AtomicReference<Boolean> animatingAfterStop = new AtomicReference<>();

        SwingUtilities.invokeAndWait(() -> {
            LoadingDotsIndicator indicator = new LoadingDotsIndicator();
            List<String> displayedMessages = new ArrayList<>();
            indicator.setLoading(true);
            displayedMessages.add(indicator.getText());
            indicator.advanceDots();
            displayedMessages.add(indicator.getText());
            indicator.advanceDots();
            displayedMessages.add(indicator.getText());
            indicator.advanceDots();
            displayedMessages.add(indicator.getText());
            indicator.setLoading(false);
            messages.set(displayedMessages);
            animatingAfterStop.set(indicator.isAnimating());
            assertEquals("", indicator.getText());
        });

        // The status text is localized (audit finding 17); only the animated dot suffix is fixed.
        String status = ResourceBundle.getBundle("gui/Bundle", Locale.getDefault())
                .getString("LoadingDotsIndicator.loadingStatus.text");
        assertEquals(List.of(status + ".", status + "..", status + "...", status + "."),
                messages.get());
        assertFalse(animatingAfterStop.get());
    }
}