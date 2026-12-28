package service;

import machine.MachineTypes;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import service.dto.OperationResult;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class EmulatorLifecycleServiceTest extends AbstractServiceTest {

    @Test
    @DisplayName("Start and pause toggle the paused flag")
    void startAndPauseToggleThePausedFlag() {
        EmulatorLifecycleService service = new EmulatorLifecycleService(spectrumProvider, cancellation);
        assertTrue(service.isPaused(), "a fresh emulator starts paused");

        service.start();
        assertFalse(service.isPaused());

        service.pause();
        assertTrue(service.isPaused());
    }

    @Test
    @DisplayName("Reset leaves the machine paused and reinitialised")
    void resetLeavesTheMachinePausedAndReinitialised() {
        EmulatorLifecycleService service = new EmulatorLifecycleService(spectrumProvider, cancellation);

        service.reset();

        assertTrue(service.isPaused());
        assertEquals(MachineTypes.SPECTRUM48K, service.currentModel());
    }

    @Test
    @DisplayName("Hard reset does not throw")
    void hardResetDoesNotThrow() {
        EmulatorLifecycleService service = new EmulatorLifecycleService(spectrumProvider, cancellation);
        service.hardReset();
        assertTrue(service.isPaused());
    }

    @Test
    @DisplayName("Set model switches model and resumes emulation")
    void setModelSwitchesModelAndResumesEmulation() {
        EmulatorLifecycleService service = new EmulatorLifecycleService(spectrumProvider, cancellation);

        OperationResult result = service.setModel(MachineTypes.SPECTRUM128K);

        assertTrue(result.success());
        assertEquals(MachineTypes.SPECTRUM128K, service.currentModel());
        assertFalse(service.isPaused(), "setModel resumes emulation");
    }

    @Test
    @DisplayName("Set model is idempotent for the active model")
    void setModelIsIdempotentForTheActiveModel() {
        EmulatorLifecycleService service = new EmulatorLifecycleService(spectrumProvider, cancellation);

        OperationResult result = service.setModel(MachineTypes.SPECTRUM48K);

        assertTrue(result.success());
        assertEquals("Already model SPECTRUM48K", result.message());
        assertTrue(service.isPaused(), "no model change leaves emulation paused");
    }

    @Test
    @DisplayName("Request reset defers the reset instead of applying it immediately")
    void requestResetDefersTheResetInsteadOfApplyingItImmediately() {
        EmulatorLifecycleService service = new EmulatorLifecycleService(spectrumProvider, cancellation);
        spectrum.getZ80().setRegPC(0x1234);

        service.requestReset();

        // The GUI's flag-based reset only marks the machine; registers are untouched until a frame runs.
        assertEquals(0x1234, spectrum.getZ80().getRegPC());
        assertTrue(service.isPaused());

        service.reset();

        assertEquals(0, spectrum.getZ80().getRegPC(), "synchronous reset re-initialises the machine");
    }

    @Test
    @DisplayName("Select model changes model without resuming emulation")
    void selectModelChangesModelWithoutResumingEmulation() {
        EmulatorLifecycleService service = new EmulatorLifecycleService(spectrumProvider, cancellation);

        service.selectModel(MachineTypes.SPECTRUM128K);

        assertEquals(MachineTypes.SPECTRUM128K, service.currentModel());
        assertTrue(service.isPaused(), "selectModel alone never resumes emulation");
    }

    @Test
    @DisplayName("Set muted toggles the sound output")
    void setMutedTogglesTheSoundOutput() {
        EmulatorLifecycleService service = new EmulatorLifecycleService(spectrumProvider, cancellation);
        assertTrue(spectrum.isMuteSound(), "the headless fixture starts muted");

        service.setMuted(false);
        assertFalse(spectrum.isMuteSound());

        service.setMuted(true);
        assertTrue(spectrum.isMuteSound());
    }

    @Test
    @DisplayName("Set speed is accepted for normal and fast rates")
    void setSpeedIsAcceptedForNormalAndFastRates() {
        EmulatorLifecycleService service = new EmulatorLifecycleService(spectrumProvider, cancellation);

        service.setSpeed(2);
        service.setSpeed(1);

        assertTrue(service.isPaused());
    }

    @Test
    @DisplayName("Reset bumps the shared cancellation counter")
    void resetBumpsTheSharedCancellationCounter() {
        EmulatorLifecycleService service = new EmulatorLifecycleService(spectrumProvider, cancellation);
        long before = cancellation.current();

        service.reset();

        assertTrue(cancellation.current() > before, "reset supersedes a pending tape bootstrap");
    }

    @Test
    @DisplayName("Set model bumps the cancellation counter only when the model changes")
    void setModelBumpsTheCancellationCounterOnlyWhenTheModelChanges() {
        EmulatorLifecycleService service = new EmulatorLifecycleService(spectrumProvider, cancellation);
        long before = cancellation.current();

        service.setModel(MachineTypes.SPECTRUM48K);
        assertEquals(before, cancellation.current(), "no model change leaves the bootstrap counter alone");

        service.setModel(MachineTypes.SPECTRUM128K);
        assertTrue(cancellation.current() > before, "a model switch supersedes a pending tape bootstrap");
    }
}
