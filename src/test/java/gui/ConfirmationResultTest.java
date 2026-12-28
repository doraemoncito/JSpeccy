package gui;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import javax.swing.JOptionPane;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * Verifies the safety mapping between {@code JOptionPane} option values and confirmation outcomes.
 * The whole point of the helper is that a dialog dismissal (window close button, Escape) must never
 * be mistaken for consent to a destructive action, so every constant is checked explicitly.
 */
class ConfirmationResultTest {

    /** Yes and OK are the only explicit approvals; both share the value 0 in JOptionPane. */
    @Test
    @DisplayName("Yes and OK are affirmative")
    void yesAndOkAreAffirmative() {
        assertEquals(ConfirmationResult.AFFIRMATIVE,
                ConfirmationResult.fromOptionValue(JOptionPane.YES_OPTION));
        assertEquals(ConfirmationResult.AFFIRMATIVE,
                ConfirmationResult.fromOptionValue(JOptionPane.OK_OPTION));
        assertEquals(0, JOptionPane.YES_OPTION);
        assertEquals(JOptionPane.OK_OPTION, JOptionPane.YES_OPTION);
    }

    /** No and Cancel are explicit rejections. */
    @Test
    @DisplayName("No and cancel are negative")
    void noAndCancelAreNegative() {
        assertEquals(ConfirmationResult.NEGATIVE,
                ConfirmationResult.fromOptionValue(JOptionPane.NO_OPTION));
        assertEquals(ConfirmationResult.NEGATIVE,
                ConfirmationResult.fromOptionValue(JOptionPane.CANCEL_OPTION));
    }

    /** The dialog close button (and Escape) yields CLOSED_OPTION, which must never count as consent. */
    @Test
    @DisplayName("Closed option is dismissed")
    void closedOptionIsDismissed() {
        assertEquals(ConfirmationResult.DISMISSED,
                ConfirmationResult.fromOptionValue(JOptionPane.CLOSED_OPTION));
        assertFalse(ConfirmationResult.fromOptionValue(JOptionPane.CLOSED_OPTION).affirmative());
    }

    /** Any unexpected value is treated defensively as a dismissal, never as approval. */
    @Test
    @DisplayName("Unknown values are dismissed")
    void unknownValuesAreDismissed() {
        assertEquals(ConfirmationResult.DISMISSED, ConfirmationResult.fromOptionValue(-42));
        assertEquals(ConfirmationResult.DISMISSED, ConfirmationResult.fromOptionValue(3));
        assertEquals(ConfirmationResult.DISMISSED, ConfirmationResult.fromOptionValue(Integer.MAX_VALUE));
    }

    /** Only the affirmative outcome unlocks destructive actions; negatives and dismissals block them. */
    @Test
    @DisplayName("Only affirmative unlocks destructive actions")
    void onlyAffirmativeUnlocksDestructiveActions() {
        assertTrue(ConfirmationResult.AFFIRMATIVE.affirmative());
        assertFalse(ConfirmationResult.NEGATIVE.affirmative());
        assertFalse(ConfirmationResult.DISMISSED.affirmative());
    }

    /**
     * The invariant the safety fix relies on: every outcome that is not an explicit Yes/OK blocks
     * the destructive action, including the legacy "cancel only" values that used to slip through.
     */
    @Test
    @DisplayName("Every non affirmative value blocks destructive actions")
    void everyNonAffirmativeValueBlocksDestructiveActions() {
        int[] blockingValues = {
                JOptionPane.NO_OPTION, JOptionPane.CANCEL_OPTION, JOptionPane.CLOSED_OPTION, -1, 3,
        };
        for (int value : blockingValues) {
            assertFalse(ConfirmationResult.fromOptionValue(value).affirmative(),
                    "value " + value + " must not be treated as approval");
        }
    }
}