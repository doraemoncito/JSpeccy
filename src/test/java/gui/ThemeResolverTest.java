package gui;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * Verifies the pure theme decision chain used by {@code JSpeccy.installLookAndFeel}: persisted
 * setting &rarr; {@link UiTheme} &rarr; light/dark &rarr; FlatLaf class name, plus the OS
 * dark-mode override. Runs fully headlessly (no Swing, no display).
 */
class ThemeResolverTest {

    @AfterEach
    void clearDarkModeOverride() {
        System.clearProperty(ThemeResolver.OS_DARK_MODE_PROPERTY);
    }

    @Test
    void mapsPersistedSettingToTheme() {
        assertEquals(UiTheme.SYSTEM, ThemeResolver.fromSetting(0));
        assertEquals(UiTheme.LIGHT, ThemeResolver.fromSetting(1));
        assertEquals(UiTheme.DARK, ThemeResolver.fromSetting(2));
    }

    @Test
    void unknownSettingFallsBackToSystem() {
        assertEquals(UiTheme.SYSTEM, ThemeResolver.fromSetting(-1));
        assertEquals(UiTheme.SYSTEM, ThemeResolver.fromSetting(3));
        assertEquals(UiTheme.SYSTEM, ThemeResolver.fromSetting(99));
    }

    @Test
    void themeRoundTripsThroughItsPersistedValue() {
        for (UiTheme theme : UiTheme.values()) {
            assertEquals(theme, ThemeResolver.fromSetting(theme.toSetting()),
                    theme + " should survive a setting round-trip");
        }
    }

    @Test
    void lightAndDarkIgnoreTheOsFlag() {
        assertFalse(ThemeResolver.resolveIsDark(UiTheme.LIGHT, false));
        assertFalse(ThemeResolver.resolveIsDark(UiTheme.LIGHT, true));
        assertTrue(ThemeResolver.resolveIsDark(UiTheme.DARK, false));
        assertTrue(ThemeResolver.resolveIsDark(UiTheme.DARK, true));
    }

    @Test
    void systemFollowsTheOsFlag() {
        assertFalse(ThemeResolver.resolveIsDark(UiTheme.SYSTEM, false));
        assertTrue(ThemeResolver.resolveIsDark(UiTheme.SYSTEM, true));
    }

    @Test
    void selectedIntelliJLookAndFeelsAreAvailableInBothThemes() throws Exception {
        var light = (com.formdev.flatlaf.FlatLaf) Class.forName(
                ThemeResolver.lookAndFeelClassName(false)).getDeclaredConstructor().newInstance();
        var dark = (com.formdev.flatlaf.FlatLaf) Class.forName(
                ThemeResolver.lookAndFeelClassName(true)).getDeclaredConstructor().newInstance();

        assertEquals("FlatLaf IntelliJ", light.getName());
        assertEquals("FlatLaf Darcula", dark.getName());
        assertFalse(light.isDark());
        assertTrue(dark.isDark());
    }

    @Test
    void osDarkModeDefaultsToLightWithoutOverride() {
        System.clearProperty(ThemeResolver.OS_DARK_MODE_PROPERTY);
        assertFalse(ThemeResolver.isOsDarkMode());
    }

    @Test
    void osDarkModeHonoursTheOverrideProperty() {
        System.setProperty(ThemeResolver.OS_DARK_MODE_PROPERTY, "true");
        assertTrue(ThemeResolver.isOsDarkMode());

        System.setProperty(ThemeResolver.OS_DARK_MODE_PROPERTY, "false");
        assertFalse(ThemeResolver.isOsDarkMode());
    }

    @Test
    void osDarkModeTreatsBlankOrInvalidOverrideAsLight() {
        System.setProperty(ThemeResolver.OS_DARK_MODE_PROPERTY, "  ");
        assertFalse(ThemeResolver.isOsDarkMode());

        System.setProperty(ThemeResolver.OS_DARK_MODE_PROPERTY, "not-a-boolean");
        assertFalse(ThemeResolver.isOsDarkMode());
    }
}