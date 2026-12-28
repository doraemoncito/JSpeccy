package joystickinput;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertTrue;

class JoystickRawTest {

    @Test
    @DisplayName("Joystick reader threads do not keep the JVM alive")
    void readerThreadIsDaemon() {
        Thread reader = JoystickRaw.createReaderThread(() -> { }, "test-joystick-reader");

        assertTrue(reader.isDaemon(), "Reader threads must not prevent JVM shutdown");
    }
}