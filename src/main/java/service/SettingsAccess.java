package service;

import java.util.Objects;
import java.util.function.Supplier;

import configuration.JSpeccySettings;
import org.springframework.beans.factory.ObjectProvider;

/**
 * Lazily resolves the shared {@link JSpeccySettings} instance for the service layer.
 *
 * <p>The MCP profile declares its settings as an eager bean, while the GUI loads them from
 * {@code ~/JSpeccy.xml} at runtime and registers the loaded instance as a singleton only once
 * {@code JSpeccy.initEmulator()} has run. Holding an {@link ObjectProvider} lets service beans be
 * created in both contexts while resolving the settings only when an operation runs, so a GUI
 * context starts cleanly before the settings file has been read.
 *
 * <p>Callers that hold the settings directly (fixed-instance factory methods used by tests and by
 * the two-argument {@code JSpeccyMcpTools} constructor) use the fixed constructor, which resolves
 * unconditionally.
 */
final class SettingsAccess {

    private final Supplier<JSpeccySettings> resolver;

    SettingsAccess(ObjectProvider<JSpeccySettings> provider) {
        this.resolver = Objects.requireNonNull(provider, "provider")::getIfAvailable;
    }

    SettingsAccess(JSpeccySettings fixedSettings) {
        Objects.requireNonNull(fixedSettings, "fixedSettings");
        this.resolver = () -> fixedSettings;
    }

    /**
     * Returns the application settings.
     *
     * @throws IllegalStateException if this application context has no {@code JSpeccySettings} bean yet
     */
    JSpeccySettings settings() {
        JSpeccySettings settings = resolver.get();
        if (settings == null) {
            throw new IllegalStateException(
                    "No JSpeccySettings is available in this application context");
        }
        return settings;
    }
}