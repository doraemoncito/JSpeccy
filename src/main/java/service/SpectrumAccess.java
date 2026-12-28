package service;

import java.util.Objects;
import java.util.function.Supplier;

import machine.Spectrum;
import org.springframework.beans.factory.ObjectProvider;

/**
 * Lazily resolves the shared {@link Spectrum} instance for the service layer.
 *
 * <p>The emulator is created eagerly by the MCP profile (a {@code Spectrum} bean), but the GUI
 * constructs its {@code Spectrum} at runtime inside {@code JSpeccy.initEmulator()} rather than as
 * a bean. Holding an {@link ObjectProvider} lets the service beans be instantiated in both
 * contexts while resolving the actual emulator only when an operation runs, so a GUI context
 * starts cleanly before {@code initEmulator()} has executed.
 *
 * <p>Callers that hold the emulator directly (instead of resolving it from an application context)
 * use the fixed-instance constructor, which resolves unconditionally.
 */
final class SpectrumAccess {

    private final Supplier<Spectrum> resolver;

    SpectrumAccess(ObjectProvider<Spectrum> provider) {
        this.resolver = Objects.requireNonNull(provider, "provider")::getIfAvailable;
    }

    SpectrumAccess(Spectrum fixedSpectrum) {
        Objects.requireNonNull(fixedSpectrum, "fixedSpectrum");
        this.resolver = () -> fixedSpectrum;
    }

    /**
     * Returns the running emulator.
     *
     * @throws IllegalStateException if this application context has no {@code Spectrum} bean yet
     */
    Spectrum spectrum() {
        Spectrum spectrum = resolver.get();
        if (spectrum == null) {
            throw new IllegalStateException(
                    "No Spectrum emulator is available in this application context");
        }
        return spectrum;
    }
}
