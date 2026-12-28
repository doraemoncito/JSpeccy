package configuration;

import jakarta.xml.bind.JAXB;
import jakarta.xml.bind.JAXBContext;
import jakarta.xml.bind.Unmarshaller;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.InputStream;
import java.io.StringReader;
import java.io.StringWriter;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * Verifies the new {@code EmulatorSettings/guiTheme} field round-trips through JAXB and that
 * configuration files written before the field existed (no {@code <guiTheme>} element) still load
 * and resolve to the System theme. Uses the bundled settings template as the starting document so
 * the assertions run against the real schema-driven model. Headless: JAXB needs no display.
 *
 * <p>Theme values mirror the XSD: 0 = System, 1 = Light, 2 = Dark.
 */
class JSpeccySettingsThemeTest {

    /** Reads the bundled {@code /schema/JSpeccy.xml} template, exactly as the GUI does at startup. */
    private JSpeccySettings readTemplate() throws Exception {
        try (InputStream in = getClass().getResourceAsStream("/schema/JSpeccy.xml")) {
            assertNotNull(in, "bundled settings template must be on the classpath");
            Unmarshaller unmarshaller = JAXBContext.newInstance("configuration").createUnmarshaller();
            return (JSpeccySettings) unmarshaller.unmarshal(in);
        }
    }

    private JSpeccySettings unmarshal(String xml) throws Exception {
        Unmarshaller unmarshaller = JAXBContext.newInstance("configuration").createUnmarshaller();
        return (JSpeccySettings) unmarshaller.unmarshal(new StringReader(xml));
    }

    private String marshal(JSpeccySettings settings) {
        StringWriter writer = new StringWriter();
        JAXB.marshal(settings, writer);
        return writer.toString();
    }

    @Test
    @DisplayName("Bundled template defaults to system theme")
    void bundledTemplateDefaultsToSystemTheme() throws Exception {
        JSpeccySettings settings = readTemplate();
        assertEquals(0, settings.getEmulatorSettings().getGuiTheme(),
                "the bundled template ships the System theme (0)");
    }

    @Test
    @DisplayName("Every theme value survives a marshal round trip")
    void everyThemeValueSurvivesAMarshalRoundTrip() throws Exception {
        JSpeccySettings settings = readTemplate();
        for (int theme = 0; theme <= 2; theme++) {
            settings.getEmulatorSettings().setGuiTheme(theme);

            String xml = marshal(settings);
            assertTrue(xml.contains("<guiTheme>"), "marshalled XML must include the theme element");

            assertEquals(theme, unmarshal(xml).getEmulatorSettings().getGuiTheme(),
                    "theme " + theme + " should round-trip through JAXB");
        }
    }

    @Test
    @DisplayName("Legacy file without theme element resolves to system")
    void legacyFileWithoutThemeElementResolvesToSystem() throws Exception {
        JSpeccySettings settings = readTemplate();
        settings.getEmulatorSettings().setGuiTheme(2); // Dark

        String legacyXml = marshal(settings).replaceAll("<guiTheme>[^<]*</guiTheme>", "");
        assertFalse(legacyXml.contains("guiTheme"), "legacy XML must not contain the theme element");

        assertEquals(0, unmarshal(legacyXml).getEmulatorSettings().getGuiTheme(),
                "a settings file predating the theme field must resolve to System (0)");
    }
}