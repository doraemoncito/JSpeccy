package jspeccy;

import gui.JSpeccy;
import machine.MachineTypes;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;

class JSpeccyCommandTest {

    @Test
    @DisplayName("Exposes explicit model override for snapshot loading")
    void exposesExplicitModelOverrideForSnapshotLoading() {
        JSpeccyCommand command = new JSpeccyCommand(mock(JSpeccy.class));
        new picocli.CommandLine(command).parseArgs("--model", "SP128K");

        assertEquals(java.util.Optional.of(MachineTypes.SPECTRUM128K), command.getModelOverride());
    }

    // Confirms Spring injects the emulator and running the command launches its visible UI.
    @Test
    @DisplayName("Spring injects emulator into command")
    void springInjectsEmulatorIntoCommand() {

        JSpeccy emulator = mock(JSpeccy.class);
        try (AnnotationConfigApplicationContext context = new AnnotationConfigApplicationContext()) {
            context.getBeanFactory().registerSingleton("emulator", emulator);
            context.register(JSpeccyCommand.class);
            context.refresh();

            JSpeccyCommand command = context.getBean(JSpeccyCommand.class);
            assertSame(emulator, command.getJSpeccy());

            command.run();

            verify(emulator).run(command);
            verify(emulator).setVisible(true);
        }
    }
}