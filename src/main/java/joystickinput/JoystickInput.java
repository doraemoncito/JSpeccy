/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package joystickinput;

import lombok.extern.slf4j.Slf4j;

import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author jsanchez
 */
@Slf4j
public class JoystickInput implements JoystickRawListener{

    int buttons[] = new int[2];
    int axis[] = new int[2];
    private void doTest() throws InterruptedException {
        JoystickRaw joy1 = null, joy2 = null;

        try {
            joy1 = new JoystickRaw(0);
            log.info("Joystick 1:[{}] found with {} buttons and {} axis", joy1.toString(), joy1.getNumButtons(), joy1.getNumAxis());
            joy1.addButtonListener(this);
            joy1.addAxisListener(this);
            joy1.start();
            joy2 = new JoystickRaw(1);
            log.info("Joystick 2:[{}] found with {} buttons and {} axis", joy2.toString(), joy2.getNumButtons(), joy2.getNumAxis());
            joy2.addButtonListener(this);
            joy2.addAxisListener(this);
            joy2.start();
            Thread.sleep(100);
        } catch (IOException ex) {
            Logger.getLogger(JoystickInput.class.getName()).log(Level.SEVERE, null, ex);
            if (joy1 == null && joy2 == null)
                return;
        }

        synchronized (this) {
            wait();
        }

        joy1.stop();
        log.info("Joystick 1 Button events: {}, Axis events: {}", buttons[0], axis[0]);
        if (joy2 != null) {
            joy2.stop();
            System.out.println(String.format("Joystick 2 Button events: %d, Axis events: %d", buttons[1], axis[1]));
        }
    }
    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) throws InterruptedException {
        new JoystickInput().doTest();
    }

    @Override
    public void buttonEvent(int joystickId, int buttonId, boolean state) {
        buttons[joystickId]++;
        if (buttonId == 16) {
            synchronized(this) {
                notify();
            }
        }
        log.info("Joystick {}: Button {} {}.", joystickId, buttonId, state ? "pressed" : "released");
    }

    @Override
    public void axisEvent(int joystickId, int axisId, short value) {
        axis[joystickId]++;
//        if (axisId < 16)
            log.info("Joystick {}: Axis {} pressed. Value = [{}]", joystickId, axisId, value);
    }
}
