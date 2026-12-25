package gui;

/**
 * Pure, headless-testable mapping between the persisted GUI theme setting, the detected OS
 * appearance and the FlatLaf look-and-feel to install.
 *
 * <p>This class deliberately has no Swing dependency so the whole decision chain
 * (setting &rarr; theme &rarr; light/dark &rarr; LAF class name) can be unit tested without a
 * display. The Swing side ({@code JSpeccy.installLookAndFeel}) only reads the resulting class
 * name and calls {@code UIManager.setLookAndFeel}.
 *
 * <h2>OS dark-mode detection</h2>
 * Java 21 exposes no standard API for the OS appearance. Detecting macOS dark mode reliably
 * would require either shelling out to {@code defaults read -g AppleInterfaceStyle} (explicitly
 * disallowed for this project) or parsing the binary {@code .GlobalPreferences.plist}, and no
 * equivalent cross-platform signal exists. {@link #isOsDarkMode()} therefore honours an explicit
 * {@code -Djspeccy.theme.dark=true|false} override (useful for tests and power users) and
 * otherwise falls back to <em>light</em>. The user can always pick Light or Dark explicitly from
 * the Options &rarr; Theme menu, and the choice is persisted.
 */
public final class ThemeResolver {

    /** System property used to force the OS dark-mode flag; parsed as a boolean when present. */
    public static final String OS_DARK_MODE_PROPERTY = "jspeccy.theme.dark";

    private static final String FLAT_LAF_LIGHT = "com.formdev.flatlaf.FlatIntelliJLaf";
    private static final String FLAT_LAF_DARK = "com.formdev.flatlaf.FlatDarculaLaf";

    private ThemeResolver() {
        // Static utility.
    }

    /**
     * Maps the persisted {@code guiTheme} integer to a {@link UiTheme}.
     *
     * @param setting the raw setting value (0 = System, 1 = Light, 2 = Dark)
     * @return the matching theme; unknown values fall back to {@link UiTheme#SYSTEM}
     */
    public static UiTheme fromSetting(int setting) {
        return switch (setting) {
            case 1 -> UiTheme.LIGHT;
            case 2 -> UiTheme.DARK;
            default -> UiTheme.SYSTEM;
        };
    }

    /**
     * Resolves whether the dark theme should be used for the given preference.
     *
     * @param setting    the user preference
     * @param osDarkMode whether the OS was detected (or forced) to be in dark mode
     * @return {@code true} for the dark FlatLaf theme, {@code false} for light
     */
    public static boolean resolveIsDark(UiTheme setting, boolean osDarkMode) {
        return switch (setting) {
            case LIGHT -> false;
            case DARK -> true;
            case SYSTEM -> osDarkMode;
        };
    }

    /**
     * Returns the fully-qualified FlatLaf class name for the given appearance.
     *
     * @param dark {@code true} for Darcula, {@code false} for IntelliJ Light
     * @return the look-and-feel class name accepted by {@code UIManager.setLookAndFeel(String)}
     */
    public static String lookAndFeelClassName(boolean dark) {
        return dark ? FLAT_LAF_DARK : FLAT_LAF_LIGHT;
    }

    /**
     * Detects whether the OS is in dark mode.
     *
     * <p>Honours the {@value #OS_DARK_MODE_PROPERTY} system property when set; otherwise falls
     * back to {@code false} (light) because no dependency-free, cross-platform dark-mode signal
     * exists on Java 21 (see the class Javadoc). Kept separate and property-driven so it is
     * testable and overridable.
     *
     * @return {@code true} when dark mode should be assumed
     */
    public static boolean isOsDarkMode() {
        String override = System.getProperty(OS_DARK_MODE_PROPERTY);
        if (override == null || override.isBlank()) {
            return false;
        }
        return Boolean.parseBoolean(override.trim());
    }
}