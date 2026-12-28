package gui;

/**
 * The GUI look-and-feel theme options offered to the user, mirroring the persisted
 * {@code guiTheme} setting in the configuration schema.
 *
 * <p>The numeric values are the ones stored in {@code ~/JSpeccy.xml}
 * ({@code EmulatorSettings/guiTheme}); keep {@link #toSetting()} and
 * {@link ThemeResolver#fromSetting(int)} in sync with the XSD.
 */
public enum UiTheme {

    /** Follow the operating system appearance; falls back to Light when it cannot be detected. */
    SYSTEM(0),

    /** Always use the FlatLaf light theme. */
    LIGHT(1),

    /** Always use the FlatLaf dark theme. */
    DARK(2);

    private final int setting;

    UiTheme(int setting) {
        this.setting = setting;
    }

    /** Returns the value persisted for this theme in the {@code guiTheme} settings element. */
    public int toSetting() {
        return setting;
    }
}