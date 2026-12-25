package gui;

import java.awt.event.InputEvent;
import java.awt.event.KeyEvent;
import java.awt.event.KeyListener;
import java.util.Arrays;

import machine.Keyboard;
import machine.Keyboard.SpectrumKey;

/**
 * Swing key listener translating AWT key events into UI-neutral {@link Keyboard} matrix
 * operations. Owns the entire physical-key mapping that used to live in {@code machine.Keyboard}:
 * the rows/bits switch, the PC-key character mapping, the Windows AltGr workaround, joystick
 * emulation through the arrow keys and the Recreated ZX passthrough. The machine package stays
 * free of AWT key-event types; this adapter is registered on the main frame in place of the
 * raw keyboard.
 */
public class SwingKeyAdapter implements KeyListener {

    private final Keyboard keyboard;
    private final boolean winBug;

    /** Pending press events used to match the released character in PC-key-mapping mode. */
    private final KeyEvent[] keyEventPending = new KeyEvent[8];

    /** Last seen PC-key-mapping setting and matrix reset generation, used to flush the buffer. */
    private boolean mapPCKeysSnapshot;
    private long resetGenerationSnapshot;

    public SwingKeyAdapter(Keyboard keyboard) {
        this.keyboard = keyboard;
        this.winBug = System.getProperty("os.name").contains("Windows");
        this.mapPCKeysSnapshot = keyboard.isMapPCKeys();
        this.resetGenerationSnapshot = keyboard.getResetGeneration();
    }

    @Override
    public void keyPressed(KeyEvent evt) {

        if (keyboard.isRZXEnabled()) {
            receiveRecreatedZXKeyEvents(evt);
            return;
        }

        syncKeyboardState();

        if (keyboard.isMapPCKeys()) {
            char keychar = evt.getKeyChar();
            if (keychar != KeyEvent.CHAR_UNDEFINED && !evt.isAltDown()) {
                if (pressedKeyChar(keychar)) {
                    for (int key = 0; key < keyEventPending.length; key++) {
                        if (keyEventPending[key] == null) {
                            keyEventPending[key] = evt;
                            break;
                        }
                    }
                    return;
                }
            }
        }

        int key = evt.getKeyCode();

        /*
         * Windows no envía el keycode VK_ALT_GRAPH y en su lugar envía dos eventos, Ctrl + Alt, en ese orden.
         * Además, una repetición de tecla consiste en múltiples eventos keyPressed y un solo evento keyReleased.
         *
         * El Ctrl es una pulsación normal y el Alt lleva activos los modificadores CTRL y ALT.
         *
         * El problema es que el primer Ctrl nos "presiona" la tecla Symbol-Shift, y hay que quitarla.
         *
         * En cualquier otro caso, la tecla Alt hay que saltársela para que sigan funcionando los
         * atajos de teclado sin producir pulsaciones espureas en el emulador.
         *
         * Además, una repetición de tecla consiste en múltiples eventos keyPressed y un solo evento keyReleased.
         *
         * Algunos teclados de Windows no tienen AltGr sino un Alt derecho. Shit yourself, little parrot!.
         */
        if (winBug && key == KeyEvent.VK_ALT && (evt.getModifiersEx() == (InputEvent.CTRL_DOWN_MASK | InputEvent.ALT_DOWN_MASK)
                || evt.getKeyLocation() == KeyEvent.KEY_LOCATION_RIGHT)) {
            key = KeyEvent.VK_ALT_GRAPH;
            keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
        } else {
            // En caso de ser Windows, si se reciben Alt + Control probablemente lo que se pulsó fue AltGr
            // Gracias a pastbytes por detectar (también) este problema e indicarme la manera de reproducirlo.
            if (evt.isAltDown() && !evt.isControlDown())
                return;
        }

        switch (key) {
            // Row B - Break/Space
            case KeyEvent.VK_SPACE:
                keyboard.setSpectrumKey(SpectrumKey.SPACE, true); // Break/Space
                break;
            case KeyEvent.VK_CONTROL:
                keyboard.setSpectrumKey(SpectrumKey.SYMBOL_SHIFT, true); // Symbol Shift
                break;
            case KeyEvent.VK_M:
                keyboard.setSpectrumKey(SpectrumKey.M, true); // M
                break;
            case KeyEvent.VK_N:
                keyboard.setSpectrumKey(SpectrumKey.N, true); // N
                break;
            case KeyEvent.VK_B:
                keyboard.setSpectrumKey(SpectrumKey.B, true); // B
                break;
            // Row ENTER - H
            case KeyEvent.VK_ENTER:
                keyboard.setSpectrumKey(SpectrumKey.ENTER, true); // ENTER
                break;
            case KeyEvent.VK_L:
                keyboard.setSpectrumKey(SpectrumKey.L, true); // L
                break;
            case KeyEvent.VK_K:
                keyboard.setSpectrumKey(SpectrumKey.K, true); // K
                break;
            case KeyEvent.VK_J:
                keyboard.setSpectrumKey(SpectrumKey.J, true); // J
                break;
            case KeyEvent.VK_H:
                keyboard.setSpectrumKey(SpectrumKey.H, true); // H
                break;
            // Row P - Y
            case KeyEvent.VK_P:
                keyboard.setSpectrumKey(SpectrumKey.P, true); // P
                break;
            case KeyEvent.VK_O:
                keyboard.setSpectrumKey(SpectrumKey.O, true); // O
                break;
            case KeyEvent.VK_I:
                keyboard.setSpectrumKey(SpectrumKey.I, true); // I
                break;
            case KeyEvent.VK_U:
                keyboard.setSpectrumKey(SpectrumKey.U, true); // U
                break;
            case KeyEvent.VK_Y:
                keyboard.setSpectrumKey(SpectrumKey.Y, true); // Y
                break;
            // Row 0 - 6
            case KeyEvent.VK_0:
                keyboard.setSpectrumKey(SpectrumKey.DIG0, true); // 0
                break;
            case KeyEvent.VK_9:
                keyboard.setSpectrumKey(SpectrumKey.DIG9, true); // 9
                break;
            case KeyEvent.VK_8:
                keyboard.setSpectrumKey(SpectrumKey.DIG8, true); // 8
                break;
            case KeyEvent.VK_7:
                keyboard.setSpectrumKey(SpectrumKey.DIG7, true); // 7
                break;
            case KeyEvent.VK_6:
                keyboard.setSpectrumKey(SpectrumKey.DIG6, true); // 6
                break;
            // Row 1 - 5
            case KeyEvent.VK_1:
                keyboard.setSpectrumKey(SpectrumKey.DIG1, true); // 1
                break;
            case KeyEvent.VK_2:
                keyboard.setSpectrumKey(SpectrumKey.DIG2, true); // 2
                break;
            case KeyEvent.VK_3:
                keyboard.setSpectrumKey(SpectrumKey.DIG3, true); // 3
                break;
            case KeyEvent.VK_4:
                keyboard.setSpectrumKey(SpectrumKey.DIG4, true); // 4
                break;
            case KeyEvent.VK_5:
                keyboard.setSpectrumKey(SpectrumKey.DIG5, true); // 5
                break;
            // Row Q - T
            case KeyEvent.VK_Q:
                keyboard.setSpectrumKey(SpectrumKey.Q, true); // Q
                break;
            case KeyEvent.VK_W:
                keyboard.setSpectrumKey(SpectrumKey.W, true); // W
                break;
            case KeyEvent.VK_E:
                keyboard.setSpectrumKey(SpectrumKey.E, true); // E
                break;
            case KeyEvent.VK_R:
                keyboard.setSpectrumKey(SpectrumKey.R, true); // R
                break;
            case KeyEvent.VK_T:
                keyboard.setSpectrumKey(SpectrumKey.T, true); // T
                break;
            // Row A - G
            case KeyEvent.VK_A:
                keyboard.setSpectrumKey(SpectrumKey.A, true); // A
                break;
            case KeyEvent.VK_S:
                keyboard.setSpectrumKey(SpectrumKey.S, true); // S
                break;
            case KeyEvent.VK_D:
                keyboard.setSpectrumKey(SpectrumKey.D, true); // D
                break;
            case KeyEvent.VK_F:
                keyboard.setSpectrumKey(SpectrumKey.F, true); // F
                break;
            case KeyEvent.VK_G:
                keyboard.setSpectrumKey(SpectrumKey.G, true); // G
                break;
            // Row Caps Shift - V
            case KeyEvent.VK_SHIFT:
                keyboard.setSpectrumKey(SpectrumKey.CAPS_SHIFT, true); // Caps Shift (+ shift tracking)
                break;
            case KeyEvent.VK_Z:
                keyboard.setSpectrumKey(SpectrumKey.Z, true); // Z
                break;
            case KeyEvent.VK_X:
                keyboard.setSpectrumKey(SpectrumKey.X, true); // X
                break;
            case KeyEvent.VK_C:
                keyboard.setSpectrumKey(SpectrumKey.C, true); // C
                break;
            case KeyEvent.VK_V:
                keyboard.setSpectrumKey(SpectrumKey.V, true); // V
                break;
            // Additional keys
            case KeyEvent.VK_BACK_SPACE:
                if (!keyboard.isShiftPressed())
                    keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // CAPS
                keyboard.pressKeyBit(SpectrumKey.DIG0); // 0
                break;
            case KeyEvent.VK_COMMA:
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.N); // N (',')
                break;
            case KeyEvent.VK_PERIOD:
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.M); // M ('.')
                break;
            case KeyEvent.VK_MINUS:
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.J); // J
                break;
            case KeyEvent.VK_PLUS:
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.K); // K
                break;
            case KeyEvent.VK_EQUALS: // UK Keyboard
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.L); // L
                break;
            case KeyEvent.VK_NUMBER_SIGN: // UK Keyboard
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.DIG3); // 3
                break;
            case KeyEvent.VK_SLASH: // UK Keyboard
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.V); // V
                break;
            case KeyEvent.VK_SEMICOLON: // UK Keyboard
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.O); // O
                break;
            case KeyEvent.VK_CAPS_LOCK:
                if (!keyboard.isShiftPressed())
                    keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // CAPS
                keyboard.pressKeyBit(SpectrumKey.DIG2); // 2  -- Caps Lock
                break;
            case KeyEvent.VK_ESCAPE:
                if (!keyboard.isShiftPressed())
                    keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.SPACE); // Space
                break;
            // Joystick emulation
            case KeyEvent.VK_LEFT:
                switch (keyboard.getMappedJoystickModel()) {
                    case NONE:
                        if (!keyboard.isShiftPressed())
                            keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps
                        // fall through
                    case CURSOR:
                        keyboard.pressKeyBit(SpectrumKey.DIG5); // 5  -- Left arrow
                        break;
                    case KEMPSTON:
                        keyboard.pressKempstonButton(1);
                        break;
                    case SINCLAIR1:
                        keyboard.pressKeyBit(SpectrumKey.DIG6); // 6 -- Left
                        break;
                    case SINCLAIR2:
                        keyboard.pressKeyBit(SpectrumKey.DIG1); // 1 -- Left
                        break;
                    case FULLER:
                        keyboard.pressFullerButton(2);
                        break;
                }
                break;
            case KeyEvent.VK_DOWN:
                switch (keyboard.getMappedJoystickModel()) {
                    case NONE:
                        if (!keyboard.isShiftPressed())
                            keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps
                        // fall through
                    case CURSOR:
                        keyboard.pressKeyBit(SpectrumKey.DIG6); // 6  -- Down arrow
                        break;
                    case KEMPSTON:
                        keyboard.pressKempstonButton(2);
                        break;
                    case SINCLAIR1:
                        keyboard.pressKeyBit(SpectrumKey.DIG8); // 8 -- Down
                        break;
                    case SINCLAIR2:
                        keyboard.pressKeyBit(SpectrumKey.DIG3); // 3 -- Down
                        break;
                    case FULLER:
                        keyboard.pressFullerButton(1);
                        break;
                }
                break;
            case KeyEvent.VK_UP:
                switch (keyboard.getMappedJoystickModel()) {
                    case NONE:
                        if (!keyboard.isShiftPressed())
                            keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps
                        // fall through
                    case CURSOR:
                        keyboard.pressKeyBit(SpectrumKey.DIG7); // 7  -- Up arrow
                        break;
                    case KEMPSTON:
                        keyboard.pressKempstonButton(3);
                        break;
                    case SINCLAIR1:
                        keyboard.pressKeyBit(SpectrumKey.DIG9); // 9 -- Up
                        break;
                    case SINCLAIR2:
                        keyboard.pressKeyBit(SpectrumKey.DIG4); // 4 -- Up
                        break;
                    case FULLER:
                        keyboard.pressFullerButton(0);
                        break;
                }
                break;
            case KeyEvent.VK_RIGHT:
                switch (keyboard.getMappedJoystickModel()) {
                    case NONE:
                        if (!keyboard.isShiftPressed())
                            keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps
                        // fall through
                    case CURSOR:
                        keyboard.pressKeyBit(SpectrumKey.DIG8); // 8  -- Right arrow
                        break;
                    case KEMPSTON:
                        keyboard.pressKempstonButton(0);
                        break;
                    case SINCLAIR1:
                        keyboard.pressKeyBit(SpectrumKey.DIG7); // 7 -- Right
                        break;
                    case SINCLAIR2:
                        keyboard.pressKeyBit(SpectrumKey.DIG2); // 2 -- Right
                        break;
                    case FULLER:
                        keyboard.pressFullerButton(3);
                        break;
                }
                break;
            case KeyEvent.VK_META:
            case KeyEvent.VK_ALT_GRAPH:
                switch (keyboard.getMappedJoystickModel()) {
                    case NONE:
                        break;
                    case KEMPSTON:
                        keyboard.pressKempstonButton(4);
                        break;
                    case CURSOR:
                    case SINCLAIR1:
                        keyboard.pressKeyBit(SpectrumKey.DIG0); // 0 -- Fire
                        break;
                    case SINCLAIR2:
                        keyboard.pressKeyBit(SpectrumKey.DIG5); // 5 -- Fire
                        break;
                    case FULLER:
                        keyboard.pressFullerButton(7);
                        break;
                }
                break;
        }
    }

    @Override
    public void keyReleased(KeyEvent evt) {

        if (keyboard.isRZXEnabled()) {
            return;
        }

        syncKeyboardState();

        if (keyboard.isMapPCKeys()) {
            char keychar = evt.getKeyChar();

            if (keychar != KeyEvent.CHAR_UNDEFINED && !evt.isAltDown()) {
                for (int key = 0; key < keyEventPending.length; key++) {
                    if (keyEventPending[key] != null
                            && evt.getKeyCode() == keyEventPending[key].getKeyCode()) {
                        keychar = keyEventPending[key].getKeyChar();
                        keyEventPending[key] = null;
                    }
                }

                if (releasedKeyChar(keychar)) {
                    return;
                }
            }
        }

        int key = evt.getKeyCode();

        /*
         * Windows no envía el keycode VK_ALT_GRAPH y en su lugar envía dos eventos, Ctrl + Alt, en ese orden.
         *
         * El Ctrl lleva activo el modificador Alt. El Alt es un evento normal.
         *
         * La tecla Alt hay que saltársela para que sigan funcionando los atajos de teclado sin
         * producir pulsaciones espureas en el emulador.
         *
         * Además, una repetición de tecla consiste en múltiples eventos keyPressed y un solo evento keyReleased.
         *
         * Algunos teclados de Windows no tienen AltGr sino un Alt derecho. Shit yourself, little parrot!.
         */
        if (winBug && ((key == KeyEvent.VK_CONTROL && evt.getModifiersEx() == InputEvent.ALT_DOWN_MASK)
                || (key == KeyEvent.VK_ALT && evt.getKeyLocation() == KeyEvent.KEY_LOCATION_RIGHT))) {
            key = KeyEvent.VK_ALT_GRAPH;
        } else {
            if (evt.isAltDown() && !evt.isControlDown())
                return;
        }

        switch (key) {
            // Row Break/Space - B
            case KeyEvent.VK_SPACE:
                keyboard.setSpectrumKey(SpectrumKey.SPACE, false); // Break/Space
                break;
            case KeyEvent.VK_CONTROL:
                keyboard.setSpectrumKey(SpectrumKey.SYMBOL_SHIFT, false); // Symbol Shift
                break;
            case KeyEvent.VK_M:
                keyboard.setSpectrumKey(SpectrumKey.M, false); // M
                break;
            case KeyEvent.VK_N:
                keyboard.setSpectrumKey(SpectrumKey.N, false); // N
                break;
            case KeyEvent.VK_B:
                keyboard.setSpectrumKey(SpectrumKey.B, false); // B
                break;
            // Row ENTER - H
            case KeyEvent.VK_ENTER:
                keyboard.setSpectrumKey(SpectrumKey.ENTER, false); // ENTER
                break;
            case KeyEvent.VK_L:
                keyboard.setSpectrumKey(SpectrumKey.L, false); // L
                break;
            case KeyEvent.VK_K:
                keyboard.setSpectrumKey(SpectrumKey.K, false); // K
                break;
            case KeyEvent.VK_J:
                keyboard.setSpectrumKey(SpectrumKey.J, false); // J
                break;
            case KeyEvent.VK_H:
                keyboard.setSpectrumKey(SpectrumKey.H, false); // H
                break;
            // Row P - Y
            case KeyEvent.VK_P:
                keyboard.setSpectrumKey(SpectrumKey.P, false); // P
                break;
            case KeyEvent.VK_O:
                keyboard.setSpectrumKey(SpectrumKey.O, false); // O
                break;
            case KeyEvent.VK_I:
                keyboard.setSpectrumKey(SpectrumKey.I, false); // I
                break;
            case KeyEvent.VK_U:
                keyboard.setSpectrumKey(SpectrumKey.U, false); // U
                break;
            case KeyEvent.VK_Y:
                keyboard.setSpectrumKey(SpectrumKey.Y, false); // Y
                break;
            // Row 0 - 6
            case KeyEvent.VK_0:
                keyboard.setSpectrumKey(SpectrumKey.DIG0, false); // 0
                break;
            case KeyEvent.VK_9:
                keyboard.setSpectrumKey(SpectrumKey.DIG9, false); // 9
                break;
            case KeyEvent.VK_8:
                keyboard.setSpectrumKey(SpectrumKey.DIG8, false); // 8
                break;
            case KeyEvent.VK_7:
                keyboard.setSpectrumKey(SpectrumKey.DIG7, false); // 7
                break;
            case KeyEvent.VK_6:
                keyboard.setSpectrumKey(SpectrumKey.DIG6, false); // 6
                break;
            // Row 1 - 5
            case KeyEvent.VK_1:
                keyboard.setSpectrumKey(SpectrumKey.DIG1, false); // 1
                break;
            case KeyEvent.VK_2:
                keyboard.setSpectrumKey(SpectrumKey.DIG2, false); // 2
                break;
            case KeyEvent.VK_3:
                keyboard.setSpectrumKey(SpectrumKey.DIG3, false); // 3
                break;
            case KeyEvent.VK_4:
                keyboard.setSpectrumKey(SpectrumKey.DIG4, false); // 4
                break;
            case KeyEvent.VK_5:
                keyboard.setSpectrumKey(SpectrumKey.DIG5, false); // 5
                break;
            // Row Q - T
            case KeyEvent.VK_Q:
                keyboard.setSpectrumKey(SpectrumKey.Q, false); // Q
                break;
            case KeyEvent.VK_W:
                keyboard.setSpectrumKey(SpectrumKey.W, false); // W
                break;
            case KeyEvent.VK_E:
                keyboard.setSpectrumKey(SpectrumKey.E, false); // E
                break;
            case KeyEvent.VK_R:
                keyboard.setSpectrumKey(SpectrumKey.R, false); // R
                break;
            case KeyEvent.VK_T:
                keyboard.setSpectrumKey(SpectrumKey.T, false); // T
                break;
            // Row A - G
            case KeyEvent.VK_A:
                keyboard.setSpectrumKey(SpectrumKey.A, false); // A
                break;
            case KeyEvent.VK_S:
                keyboard.setSpectrumKey(SpectrumKey.S, false); // S
                break;
            case KeyEvent.VK_D:
                keyboard.setSpectrumKey(SpectrumKey.D, false); // D
                break;
            case KeyEvent.VK_F:
                keyboard.setSpectrumKey(SpectrumKey.F, false); // F
                break;
            case KeyEvent.VK_G:
                keyboard.setSpectrumKey(SpectrumKey.G, false); // G
                break;
            // Row Caps Shift - V
            case KeyEvent.VK_SHIFT:
                keyboard.setSpectrumKey(SpectrumKey.CAPS_SHIFT, false); // Caps Shift (+ shift tracking)
                break;
            case KeyEvent.VK_Z:
                keyboard.setSpectrumKey(SpectrumKey.Z, false); // Z
                break;
            case KeyEvent.VK_X:
                keyboard.setSpectrumKey(SpectrumKey.X, false); // X
                break;
            case KeyEvent.VK_C:
                keyboard.setSpectrumKey(SpectrumKey.C, false); // C
                break;
            case KeyEvent.VK_V:
                keyboard.setSpectrumKey(SpectrumKey.V, false); // V
                break;
            // Additional keys
            case KeyEvent.VK_BACK_SPACE:
                if (!keyboard.isShiftPressed()) {
                    keyboard.releaseKeyBit(SpectrumKey.CAPS_SHIFT); // CAPS
                }
                keyboard.releaseKeyBit(SpectrumKey.DIG0); // 0
                break;
            case KeyEvent.VK_COMMA:
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.N); // N
                break;
            case KeyEvent.VK_PERIOD:
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.M); // M
                break;
            case KeyEvent.VK_MINUS:
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.J); // J
                break;
            case KeyEvent.VK_PLUS:
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.K); // K
                break;
            case KeyEvent.VK_EQUALS: // UK Keyboard
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.L); // L
                break;
            case KeyEvent.VK_NUMBER_SIGN: // UK Keyboard
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.DIG3); // 3
                break;
            case KeyEvent.VK_SLASH: // UK Keyboard
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.V); // V
                break;
            case KeyEvent.VK_SEMICOLON: // UK Keyboard
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.O); // O
                break;
            case KeyEvent.VK_CAPS_LOCK:
                if (!keyboard.isShiftPressed()) {
                    keyboard.releaseKeyBit(SpectrumKey.CAPS_SHIFT); // CAPS
                }
                keyboard.releaseKeyBit(SpectrumKey.DIG2); // 2
                break;
            case KeyEvent.VK_ESCAPE:
                if (!keyboard.isShiftPressed()) {
                    keyboard.releaseKeyBit(SpectrumKey.CAPS_SHIFT); // CAPS
                }
                keyboard.releaseKeyBit(SpectrumKey.SPACE); // Space
                break;
            // Joystick emulation
            case KeyEvent.VK_LEFT:
                switch (keyboard.getMappedJoystickModel()) {
                    case NONE:
                        if (!keyboard.isShiftPressed()) {
                            keyboard.releaseKeyBit(SpectrumKey.CAPS_SHIFT); // CAPS
                        }
                        // fall through
                    case CURSOR:
                        keyboard.releaseKeyBit(SpectrumKey.DIG5); // 5 -- Left arrow
                        break;
                    case KEMPSTON:
                        keyboard.releaseKempstonButton(1);
                        break;
                    case SINCLAIR1:
                        keyboard.releaseKeyBit(SpectrumKey.DIG6); // 6 -- Left
                        break;
                    case SINCLAIR2:
                        keyboard.releaseKeyBit(SpectrumKey.DIG1); // 1 -- Left
                        break;
                    case FULLER:
                        keyboard.releaseFullerButton(2);
                        break;
                }
                break;
            case KeyEvent.VK_DOWN:
                switch (keyboard.getMappedJoystickModel()) {
                    case NONE:
                        if (!keyboard.isShiftPressed()) {
                            keyboard.releaseKeyBit(SpectrumKey.CAPS_SHIFT); // CAPS
                        }
                        // fall through
                    case CURSOR:
                        keyboard.releaseKeyBit(SpectrumKey.DIG6); // 6 -- Down arrow
                        break;
                    case KEMPSTON:
                        keyboard.releaseKempstonButton(2);
                        break;
                    case SINCLAIR1:
                        keyboard.releaseKeyBit(SpectrumKey.DIG8); // 8 -- Down
                        break;
                    case SINCLAIR2:
                        keyboard.releaseKeyBit(SpectrumKey.DIG3); // 3 -- Down
                        break;
                    case FULLER:
                        keyboard.releaseFullerButton(1);
                        break;
                }
                break;
            case KeyEvent.VK_UP:
                switch (keyboard.getMappedJoystickModel()) {
                    case NONE:
                        if (!keyboard.isShiftPressed()) {
                            keyboard.releaseKeyBit(SpectrumKey.CAPS_SHIFT); // CAPS
                        }
                        // fall through
                    case CURSOR:
                        keyboard.releaseKeyBit(SpectrumKey.DIG7); // 7 -- Up arrow
                        break;
                    case KEMPSTON:
                        keyboard.releaseKempstonButton(3);
                        break;
                    case SINCLAIR1:
                        keyboard.releaseKeyBit(SpectrumKey.DIG9); // 9 -- Up
                        break;
                    case SINCLAIR2:
                        keyboard.releaseKeyBit(SpectrumKey.DIG4); // 4 -- Up
                        break;
                    case FULLER:
                        keyboard.releaseFullerButton(0);
                        break;
                }
                break;
            case KeyEvent.VK_RIGHT:
                switch (keyboard.getMappedJoystickModel()) {
                    case NONE:
                        if (!keyboard.isShiftPressed()) {
                            keyboard.releaseKeyBit(SpectrumKey.CAPS_SHIFT); // CAPS
                        }
                        // fall through
                    case CURSOR:
                        keyboard.releaseKeyBit(SpectrumKey.DIG8); // 8 -- Right arrow
                        break;
                    case KEMPSTON:
                        keyboard.releaseKempstonButton(0);
                        break;
                    case SINCLAIR1:
                        keyboard.releaseKeyBit(SpectrumKey.DIG7); // 7 -- Right
                        break;
                    case SINCLAIR2:
                        keyboard.releaseKeyBit(SpectrumKey.DIG2); // 2 -- Right
                        break;
                    case FULLER:
                        keyboard.releaseFullerButton(3);
                        break;
                }
                break;
            case KeyEvent.VK_META:
            case KeyEvent.VK_ALT_GRAPH:
                switch (keyboard.getMappedJoystickModel()) {
                    case NONE:
                        break;
                    case KEMPSTON:
                        keyboard.releaseKempstonButton(4);
                        break;
                    case CURSOR:
                    case SINCLAIR1:
                        keyboard.releaseKeyBit(SpectrumKey.DIG0); // 0 -- Fire
                        break;
                    case SINCLAIR2:
                        keyboard.releaseKeyBit(SpectrumKey.DIG5); // 5 -- Fire
                        break;
                    case FULLER:
                        keyboard.releaseFullerButton(7);
                        break;
                }
                break;
        }
    }

    @Override
    public void keyTyped(KeyEvent evt) {
        // The Spectrum matrix is edge-triggered by press/release events; typed events carry no state.
    }

    /**
     * Flushes the pending press-event buffer when the PC-key-mapping setting or the machine
     * reset generation changed since the previous event, reproducing the buffer resets the
     * legacy {@code Keyboard.setMapPCKeys}/{@code Keyboard.reset} performed.
     */
    private void syncKeyboardState() {
        if (keyboard.isMapPCKeys() != mapPCKeysSnapshot) {
            mapPCKeysSnapshot = keyboard.isMapPCKeys();
            Arrays.fill(keyEventPending, null);
        }
        if (keyboard.getResetGeneration() != resetGenerationSnapshot) {
            resetGenerationSnapshot = keyboard.getResetGeneration();
            Arrays.fill(keyEventPending, null);
        }
    }

    private boolean pressedKeyChar(char keyChar) {
        boolean done = true;

        if (keyboard.isShiftPressed()) {
            keyboard.releaseKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
        }

        switch (keyChar) {
            case '!':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.DIG1); // 1
                break;
            case '"':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.P); // P
                break;
            case '#':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.DIG3); // 3
                break;
            case '$':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.DIG4); // 4
                break;
            case '%':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.DIG5); // 5
                break;
            case '&':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.DIG6); // 6
                break;
            case '\'':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.DIG7); // 7
                break;
            case '(':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.DIG8); // 8
                break;
            case ')':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.DIG9); // 9
                break;
            case '*':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.B); // b
                break;
            case '+':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.K); // K
                break;
            case ',':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.N); // n
                break;
            case '-':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.J); // J
                break;
            case '.':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.M); // m
                break;
            case '/':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.V); // V
                break;
            case '0':
                keyboard.pressKeyBit(SpectrumKey.DIG0); // 0
                break;
            case '1':
                keyboard.pressKeyBit(SpectrumKey.DIG1); // 1
                break;
            case '2':
                keyboard.pressKeyBit(SpectrumKey.DIG2); // 2
                break;
            case '3':
                keyboard.pressKeyBit(SpectrumKey.DIG3); // 3
                break;
            case '4':
                keyboard.pressKeyBit(SpectrumKey.DIG4); // 4
                break;
            case '5':
                keyboard.pressKeyBit(SpectrumKey.DIG5); // 5
                break;
            case '6':
                keyboard.pressKeyBit(SpectrumKey.DIG6); // 6
                break;
            case '7':
                keyboard.pressKeyBit(SpectrumKey.DIG7); // 7
                break;
            case '8':
                keyboard.pressKeyBit(SpectrumKey.DIG8); // 8
                break;
            case '9':
                keyboard.pressKeyBit(SpectrumKey.DIG9); // 9
                break;
            case ':':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.Z); // Z
                break;
            case ';':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.O); // O
                break;
            case '<':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.R); // R
                break;
            case '=':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.L); // L
                break;
            case '>':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.T); // T
                break;
            case '?':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.C); // C
                break;
            case '@':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.DIG2); // 2
                break;
            case 'A':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.A); // A
                break;
            case 'B':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.B); // B
                break;
            case 'C':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.C); // c
                break;
            case 'D':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.D); // D
                break;
            case 'E':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.E); // E
                break;
            case 'F':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.F); // F
                break;
            case 'G':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.G); // G
                break;
            case 'H':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.H); // H
                break;
            case 'I':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.I); // I
                break;
            case 'J':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.J); // J
                break;
            case 'K':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.K); // K
                break;
            case 'L':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.L); // L
                break;
            case 'M':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.M); // M
                break;
            case 'N':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.N); // N
                break;
            case 'O':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.O); // O
                break;
            case 'P':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.P); // P
                break;
            case 'Q':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.Q); // Q
                break;
            case 'R':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.R); // R
                break;
            case 'S':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.S); // S
                break;
            case 'T':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.T); // T
                break;
            case 'U':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.U); // U
                break;
            case 'V':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.V); // v
                break;
            case 'W':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.W); // W
                break;
            case 'X':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.X); // x
                break;
            case 'Y':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.Y); // Y
                break;
            case 'Z':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.Z); // z
                break;
            case '[':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.Y); // Y
                break;
            case '\\':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.D); // D
                break;
            case ']':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.U); // U
                break;
            case '_':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.DIG0); // 0
                break;
            case 'a':
                keyboard.pressKeyBit(SpectrumKey.A); // A
                break;
            case 'b':
                keyboard.pressKeyBit(SpectrumKey.B); // B
                break;
            case 'c':
                keyboard.pressKeyBit(SpectrumKey.C); // C
                break;
            case 'd':
                keyboard.pressKeyBit(SpectrumKey.D); // D
                break;
            case 'e':
                keyboard.pressKeyBit(SpectrumKey.E); // E
                break;
            case 'f':
                keyboard.pressKeyBit(SpectrumKey.F); // F
                break;
            case 'g':
                keyboard.pressKeyBit(SpectrumKey.G); // G
                break;
            case 'h':
                keyboard.pressKeyBit(SpectrumKey.H); // H
                break;
            case 'i':
                keyboard.pressKeyBit(SpectrumKey.I); // I
                break;
            case 'j':
                keyboard.pressKeyBit(SpectrumKey.J); // J
                break;
            case 'k':
                keyboard.pressKeyBit(SpectrumKey.K); // K
                break;
            case 'l':
                keyboard.pressKeyBit(SpectrumKey.L); // L
                break;
            case 'm':
                keyboard.pressKeyBit(SpectrumKey.M); // M
                break;
            case 'n':
                keyboard.pressKeyBit(SpectrumKey.N); // N
                break;
            case 'o':
                keyboard.pressKeyBit(SpectrumKey.O); // O
                break;
            case 'p':
                keyboard.pressKeyBit(SpectrumKey.P); // P
                break;
            case 'q':
                keyboard.pressKeyBit(SpectrumKey.Q); // Q
                break;
            case 'r':
                keyboard.pressKeyBit(SpectrumKey.R); // R
                break;
            case 's':
                keyboard.pressKeyBit(SpectrumKey.S); // S
                break;
            case 't':
                keyboard.pressKeyBit(SpectrumKey.T); // T
                break;
            case 'u':
                keyboard.pressKeyBit(SpectrumKey.U); // U
                break;
            case 'v':
                keyboard.pressKeyBit(SpectrumKey.V); // V
                break;
            case 'w':
                keyboard.pressKeyBit(SpectrumKey.W); // W
                break;
            case 'x':
                keyboard.pressKeyBit(SpectrumKey.X); // X
                break;
            case 'y':
                keyboard.pressKeyBit(SpectrumKey.Y); // Y
                break;
            case 'z':
                keyboard.pressKeyBit(SpectrumKey.Z); // Z
                break;
            case '{':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.F); // F
                break;
            case '|':
            case '\u00a6': // Spanish keyboard
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.S); // S
                break;
            case '}':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.G); // G
                break;
            case '~':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.A); // A
                break;
            case '\u00a9': // Mac only
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.P); // P
                break;
            case '`': // PC only
            case '\u00a7': // Mac only
            case '\u00a1': // Spanish keyboard only
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.DIG1); // 1 (EDIT mode)
                break;
            case '\u00ac': // PC only
            case '\u00b1': // Mac only
            case '\u00bf': // Spanish keyboard only
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.DIG9); // 9 (GRAPHICS mode)
                break;
            case '\u00a3':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.pressKeyBit(SpectrumKey.X); // x
                break;
            case '\u00ba':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift -- Extended Mode
                break;
            default:
                if (keyboard.isShiftPressed()) {
                    keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                }
                done = false;
        }
        return done;
    }

    private boolean releasedKeyChar(char keyChar) {
        boolean done = true;

        switch (keyChar) {
            case '!':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.DIG1); // 1
                break;
            case '"':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.P); // P
                break;
            case '#':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.DIG3); // 3
                break;
            case '$':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.DIG4); // 4
                break;
            case '%':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.DIG5); // 5
                break;
            case '&':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.DIG6); // 6
                break;
            case '\'':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.DIG7); // 7
                break;
            case '(':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.DIG8); // 8
                break;
            case ')':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.DIG9); // 9
                break;
            case '*':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.B); // b
                break;
            case '+':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.K); // K
                break;
            case ',':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.N); // n
                break;
            case '-':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.J); // J
                break;
            case '.':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.M); // M
                break;
            case '/':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.V); // V
                break;
            case '0':
                keyboard.releaseKeyBit(SpectrumKey.DIG0); // 0
                break;
            case '1':
                keyboard.releaseKeyBit(SpectrumKey.DIG1); // 1
                break;
            case '2':
                keyboard.releaseKeyBit(SpectrumKey.DIG2); // 2
                break;
            case '3':
                keyboard.releaseKeyBit(SpectrumKey.DIG3); // 3
                break;
            case '4':
                keyboard.releaseKeyBit(SpectrumKey.DIG4); // 4
                break;
            case '5':
                keyboard.releaseKeyBit(SpectrumKey.DIG5); // 5
                break;
            case '6':
                keyboard.releaseKeyBit(SpectrumKey.DIG6); // 6
                break;
            case '7':
                keyboard.releaseKeyBit(SpectrumKey.DIG7); // 7
                break;
            case '8':
                keyboard.releaseKeyBit(SpectrumKey.DIG8); // 8
                break;
            case '9':
                keyboard.releaseKeyBit(SpectrumKey.DIG9); // 9
                break;
            case ':':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.Z); // Z
                break;
            case ';':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.O); // O
                break;
            case '<':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.R); // R
                break;
            case '=':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.L); // L
                break;
            case '>':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.T); // T
                break;
            case '?':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.C); // C
                break;
            case '@':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.DIG2); // 2
                break;
            case 'A':
                keyboard.releaseKeyBit(SpectrumKey.A); // A
                break;
            case 'B':
                keyboard.releaseKeyBit(SpectrumKey.B); // B
                break;
            case 'C':
                keyboard.releaseKeyBit(SpectrumKey.C); // C
                break;
            case 'D':
                keyboard.releaseKeyBit(SpectrumKey.D); // D
                break;
            case 'E':
                keyboard.releaseKeyBit(SpectrumKey.E); // E
                break;
            case 'F':
                keyboard.releaseKeyBit(SpectrumKey.F); // F
                break;
            case 'G':
                keyboard.releaseKeyBit(SpectrumKey.G); // G
                break;
            case 'H':
                keyboard.releaseKeyBit(SpectrumKey.H); // H
                break;
            case 'I':
                keyboard.releaseKeyBit(SpectrumKey.I); // I
                break;
            case 'J':
                keyboard.releaseKeyBit(SpectrumKey.J); // J
                break;
            case 'K':
                keyboard.releaseKeyBit(SpectrumKey.K); // K
                break;
            case 'L':
                keyboard.releaseKeyBit(SpectrumKey.L); // L
                break;
            case 'M':
                keyboard.releaseKeyBit(SpectrumKey.M); // M
                break;
            case 'N':
                keyboard.releaseKeyBit(SpectrumKey.N); // N
                break;
            case 'O':
                keyboard.releaseKeyBit(SpectrumKey.O); // O
                break;
            case 'P':
                keyboard.releaseKeyBit(SpectrumKey.P); // P
                break;
            case 'Q':
                keyboard.releaseKeyBit(SpectrumKey.Q); // Q
                break;
            case 'R':
                keyboard.releaseKeyBit(SpectrumKey.R); // R
                break;
            case 'S':
                keyboard.releaseKeyBit(SpectrumKey.S); // S
                break;
            case 'T':
                keyboard.releaseKeyBit(SpectrumKey.T); // T
                break;
            case 'U':
                keyboard.releaseKeyBit(SpectrumKey.U); // U
                break;
            case 'V':
                keyboard.releaseKeyBit(SpectrumKey.V); // V
                break;
            case 'W':
                keyboard.releaseKeyBit(SpectrumKey.W); // W
                break;
            case 'X':
                keyboard.releaseKeyBit(SpectrumKey.X); // X
                break;
            case 'Y':
                keyboard.releaseKeyBit(SpectrumKey.Y); // Y
                break;
            case 'Z':
                keyboard.releaseKeyBit(SpectrumKey.Z); // Z
                break;
            case '[':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.Y); // Y
                break;
            case '\\':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.D); // D
                break;
            case ']':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.U); // U
                break;
            case '_':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.DIG0); // 0
                break;
            case 'a':
                keyboard.releaseKeyBit(SpectrumKey.A); // A
                break;
            case 'b':
                keyboard.releaseKeyBit(SpectrumKey.B); // B
                break;
            case 'c':
                keyboard.releaseKeyBit(SpectrumKey.C); // C
                break;
            case 'd':
                keyboard.releaseKeyBit(SpectrumKey.D); // D
                break;
            case 'e':
                keyboard.releaseKeyBit(SpectrumKey.E); // E
                break;
            case 'f':
                keyboard.releaseKeyBit(SpectrumKey.F); // F
                break;
            case 'g':
                keyboard.releaseKeyBit(SpectrumKey.G); // G
                break;
            case 'h':
                keyboard.releaseKeyBit(SpectrumKey.H); // H
                break;
            case 'i':
                keyboard.releaseKeyBit(SpectrumKey.I); // I
                break;
            case 'j':
                keyboard.releaseKeyBit(SpectrumKey.J); // J
                break;
            case 'k':
                keyboard.releaseKeyBit(SpectrumKey.K); // K
                break;
            case 'l':
                keyboard.releaseKeyBit(SpectrumKey.L); // L
                break;
            case 'm':
                keyboard.releaseKeyBit(SpectrumKey.M); // M
                break;
            case 'n':
                keyboard.releaseKeyBit(SpectrumKey.N); // N
                break;
            case 'o':
                keyboard.releaseKeyBit(SpectrumKey.O); // O
                break;
            case 'p':
                keyboard.releaseKeyBit(SpectrumKey.P); // P
                break;
            case 'q':
                keyboard.releaseKeyBit(SpectrumKey.Q); // Q
                break;
            case 'r':
                keyboard.releaseKeyBit(SpectrumKey.R); // R
                break;
            case 's':
                keyboard.releaseKeyBit(SpectrumKey.S); // S
                break;
            case 't':
                keyboard.releaseKeyBit(SpectrumKey.T); // T
                break;
            case 'u':
                keyboard.releaseKeyBit(SpectrumKey.U); // U
                break;
            case 'v':
                keyboard.releaseKeyBit(SpectrumKey.V); // V
                break;
            case 'w':
                keyboard.releaseKeyBit(SpectrumKey.W); // W
                break;
            case 'x':
                keyboard.releaseKeyBit(SpectrumKey.X); // X
                break;
            case 'y':
                keyboard.releaseKeyBit(SpectrumKey.Y); // Y
                break;
            case 'z':
                keyboard.releaseKeyBit(SpectrumKey.Z); // Z
                break;
            case '{':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.F); // F
                break;
            case '|':
            case '\u00a6': // Spanish keyboard
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.S); // S
                break;
            case '}':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.G); // G
                break;
            case '~':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.A); // A
                break;
            case '\u00a9': // Mac only
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.P); // P
                break;
            case '`':
            case '\u00a7': // Mac only
            case '\u00a1': // Spanish keyboard
                keyboard.releaseKeyBit(SpectrumKey.DIG1); // 1
                break;
            case '\u00ac':
            case '\u00b1': // Mac only
            case '\u00bf': // Spanish keyboard
                keyboard.releaseKeyBit(SpectrumKey.DIG9); // 9 (Graphics mode)
                break;
            case '\u00a3': // Pound sign
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                keyboard.releaseKeyBit(SpectrumKey.X); // X
                break;
            case '\u00ba': // Spanish keyboard only
                keyboard.releaseKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift -- Extended Mode
                break;
            default:
                if (keyboard.isShiftPressed()) {
                    keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                }
                done = false;
        }
        return done;
    }

    /**
     * Recreated ZX passthrough: while an RZX replay is active, the replay's character events are
     * applied straight to the matrix through this legacy character map, bypassing the physical
     * key mapping. Key releases are ignored, exactly as the legacy handler did.
     */
    private void receiveRecreatedZXKeyEvents(KeyEvent evt) {

        switch (evt.getKeyChar()) {
            case '!':
                keyboard.pressKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                break;
            case '$':
                keyboard.releaseKeyBit(SpectrumKey.SYMBOL_SHIFT); // Symbol Shift
                break;
            case '%':
                keyboard.pressKeyBit(SpectrumKey.SPACE); // Break/Space
                break;
            case ',':
                keyboard.pressKeyBit(SpectrumKey.B); // B
                break;
            case '-':
                keyboard.pressKeyBit(SpectrumKey.X); // X
                break;
            case '.':
                keyboard.releaseKeyBit(SpectrumKey.B); // B
                break;
            case '/':
                keyboard.pressKeyBit(SpectrumKey.N); // N
                break;
            case '0':
                keyboard.pressKeyBit(SpectrumKey.J); // J
                break;
            case '1':
                keyboard.releaseKeyBit(SpectrumKey.J); // J
                break;
            case '2':
                keyboard.pressKeyBit(SpectrumKey.K); // K
                break;
            case '3':
                keyboard.releaseKeyBit(SpectrumKey.K); // K
                break;
            case '4':
                keyboard.pressKeyBit(SpectrumKey.L); // L
                break;
            case '5':
                keyboard.releaseKeyBit(SpectrumKey.L); // L
                break;
            case '6':
                keyboard.pressKeyBit(SpectrumKey.ENTER); // ENTER
                break;
            case '7':
                keyboard.releaseKeyBit(SpectrumKey.ENTER); // ENTER
                break;
            case '8':
                keyboard.pressKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                break;
            case '9':
                keyboard.releaseKeyBit(SpectrumKey.CAPS_SHIFT); // Caps Shift
                break;
            case ':':
                keyboard.releaseKeyBit(SpectrumKey.V); // V
                break;
            case ';':
                keyboard.pressKeyBit(SpectrumKey.V); // V
                break;
            case '<':
                keyboard.pressKeyBit(SpectrumKey.Z); // Z
                break;
            case '=':
                keyboard.releaseKeyBit(SpectrumKey.X); // X
                break;
            case '>':
                keyboard.releaseKeyBit(SpectrumKey.Z); // Z
                break;
            case '?':
                keyboard.releaseKeyBit(SpectrumKey.N); // N
                break;
            case 'a':
                keyboard.pressKeyBit(SpectrumKey.DIG1); // 1
                break;
            case 'b':
                keyboard.releaseKeyBit(SpectrumKey.DIG1); // 1
                break;
            case 'c':
                keyboard.pressKeyBit(SpectrumKey.DIG2); // 2
                break;
            case 'd':
                keyboard.releaseKeyBit(SpectrumKey.DIG2); // 2
                break;
            case 'e':
                keyboard.pressKeyBit(SpectrumKey.DIG3); // 3
                break;
            case 'f':
                keyboard.releaseKeyBit(SpectrumKey.DIG3); // 3
                break;
            case 'g':
                keyboard.pressKeyBit(SpectrumKey.DIG4); // 4
                break;
            case 'h':
                keyboard.releaseKeyBit(SpectrumKey.DIG4); // 4
                break;
            case 'i':
                keyboard.pressKeyBit(SpectrumKey.DIG5); // 5
                break;
            case 'j':
                keyboard.releaseKeyBit(SpectrumKey.DIG5); // 5
                break;
            case 'k':
                keyboard.pressKeyBit(SpectrumKey.DIG6); // 6
                break;
            case 'l':
                keyboard.releaseKeyBit(SpectrumKey.DIG6); // 6
                break;
            case 'm':
                keyboard.pressKeyBit(SpectrumKey.DIG7); // 7
                break;
            case 'n':
                keyboard.releaseKeyBit(SpectrumKey.DIG7); // 7
                break;
            case 'o':
                keyboard.pressKeyBit(SpectrumKey.DIG8); // 8
                break;
            case 'p':
                keyboard.releaseKeyBit(SpectrumKey.DIG8); // 8
                break;
            case 'q':
                keyboard.pressKeyBit(SpectrumKey.DIG9); // 9
                break;
            case 'r':
                keyboard.releaseKeyBit(SpectrumKey.DIG9); // 9
                break;
            case 's':
                keyboard.pressKeyBit(SpectrumKey.DIG0); // 0
                break;
            case 't':
                keyboard.releaseKeyBit(SpectrumKey.DIG0); // 0
                break;
            case 'u':
                keyboard.pressKeyBit(SpectrumKey.Q); // Q
                break;
            case 'v':
                keyboard.releaseKeyBit(SpectrumKey.Q); // Q
                break;
            case 'w':
                keyboard.pressKeyBit(SpectrumKey.W); // W
                break;
            case 'x':
                keyboard.releaseKeyBit(SpectrumKey.W); // W
                break;
            case 'y':
                keyboard.pressKeyBit(SpectrumKey.E); // E
                break;
            case 'z':
                keyboard.releaseKeyBit(SpectrumKey.E); // E
                break;
            case 'A':
                keyboard.pressKeyBit(SpectrumKey.R); // R
                break;
            case 'B':
                keyboard.releaseKeyBit(SpectrumKey.R); // R
                break;
            case 'C':
                keyboard.pressKeyBit(SpectrumKey.T); // T
                break;
            case 'D':
                keyboard.releaseKeyBit(SpectrumKey.T); // T
                break;
            case 'E':
                keyboard.pressKeyBit(SpectrumKey.Y); // Y
                break;
            case 'F':
                keyboard.releaseKeyBit(SpectrumKey.Y); // Y
                break;
            case 'G':
                keyboard.pressKeyBit(SpectrumKey.U); // U
                break;
            case 'H':
                keyboard.releaseKeyBit(SpectrumKey.U); // U
                break;
            case 'I':
                keyboard.pressKeyBit(SpectrumKey.I); // I
                break;
            case 'J':
                keyboard.releaseKeyBit(SpectrumKey.I); // I
                break;
            case 'K':
                keyboard.pressKeyBit(SpectrumKey.O); // O
                break;
            case 'L':
                keyboard.releaseKeyBit(SpectrumKey.O); // O
                break;
            case 'M':
                keyboard.pressKeyBit(SpectrumKey.P); // P
                break;
            case 'N':
                keyboard.releaseKeyBit(SpectrumKey.P); // P
                break;
            case 'O':
                keyboard.pressKeyBit(SpectrumKey.A); // A
                break;
            case 'P':
                keyboard.releaseKeyBit(SpectrumKey.A); // A
                break;
            case 'Q':
                keyboard.pressKeyBit(SpectrumKey.S); // S
                break;
            case 'R':
                keyboard.releaseKeyBit(SpectrumKey.S); // S
                break;
            case 'S':
                keyboard.pressKeyBit(SpectrumKey.D); // D
                break;
            case 'T':
                keyboard.releaseKeyBit(SpectrumKey.D); // D
                break;
            case 'U':
                keyboard.pressKeyBit(SpectrumKey.F); // F
                break;
            case 'V':
                keyboard.releaseKeyBit(SpectrumKey.F); // F
                break;
            case 'W':
                keyboard.pressKeyBit(SpectrumKey.G); // G
                break;
            case 'X':
                keyboard.releaseKeyBit(SpectrumKey.G); // G
                break;
            case 'Y':
                keyboard.pressKeyBit(SpectrumKey.H); // H
                break;
            case 'Z':
                keyboard.releaseKeyBit(SpectrumKey.H); // H
                break;
            case '[':
                keyboard.pressKeyBit(SpectrumKey.C); // C
                break;
            case ']':
                keyboard.releaseKeyBit(SpectrumKey.C); // C
                break;
            case '^':
                keyboard.releaseKeyBit(SpectrumKey.SPACE); // Break/Space
                break;
            case '{':
                keyboard.pressKeyBit(SpectrumKey.M); // M
                break;
            case '}':
                keyboard.releaseKeyBit(SpectrumKey.M); // M
                break;
            default:
                break;
        }
    }
}