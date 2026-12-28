package gui;

import javax.swing.JOptionPane;

/**
 * Maps the integer option values returned by {@code JOptionPane} confirmation dialogs onto the
 * three outcomes a safety prompt can produce, so destructive actions are only performed after an
 * explicit affirmative answer.
 *
 * <p>Dialogs built with {@code YES_NO_OPTION} / {@code OK_CANCEL_OPTION} return
 * {@link JOptionPane#YES_OPTION} (== {@link JOptionPane#OK_OPTION}), {@link JOptionPane#NO_OPTION}
 * (== {@link JOptionPane#CANCEL_OPTION}) or {@link JOptionPane#CLOSED_OPTION} when the user
 * dismisses the dialog with the window close button or Escape. Treating only one of those values
 * as "cancel" (the legacy pattern) lets a dismissal execute the destructive action; this helper
 * makes dismissals map to {@link #DISMISSED}, which callers must treat like a negative answer.
 */
public enum ConfirmationResult {

    /** The user explicitly approved the prompted action (Yes or OK). */
    AFFIRMATIVE,

    /** The user explicitly rejected the prompted action (No or Cancel). */
    NEGATIVE,

    /** The dialog was dismissed without an answer (window close button, Escape); never consent. */
    DISMISSED;

    /**
     * Maps a {@code JOptionPane} option value onto its safety outcome. Unknown values (including
     * {@link JOptionPane#CLOSED_OPTION}) are treated as dismissals.
     *
     * @param optionValue the value returned by a confirmation dialog
     * @return the outcome the caller must act on
     */
    public static ConfirmationResult fromOptionValue(int optionValue) {
        if (optionValue == JOptionPane.OK_OPTION || optionValue == JOptionPane.YES_OPTION) {
            return AFFIRMATIVE;
        }
        if (optionValue == JOptionPane.NO_OPTION || optionValue == JOptionPane.CANCEL_OPTION) {
            return NEGATIVE;
        }
        return DISMISSED;
    }

    /**
     * Whether the user explicitly approved the prompted action. Only this outcome may trigger a
     * destructive operation; {@link #DISMISSED} must behave like {@link #NEGATIVE}.
     *
     * @return {@code true} for an explicit Yes/OK
     */
    public boolean affirmative() {
        return this == AFFIRMATIVE;
    }
}