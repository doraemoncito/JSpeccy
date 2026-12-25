/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package machine;

import joystickinput.JoystickRaw;

import java.util.Arrays;

/**
 * UI-neutral Spectrum keyboard matrix. Applies key state changes from synthetic
 * {@link SpectrumKey} input (MCP mode) or from the GUI key adapter; the physical AWT
 * key-event mapping lives in the GUI, not here.
 *
 * @author jsanchez
 */
public class Keyboard {

    /**
     * Spectrum keys that can be applied to the keyboard matrix without AWT events.
     * Letters, digits and special keys carry their matrix position (row, column);
     * cursor keys are resolved to CAPS SHIFT plus a number key by {@link #setSpectrumKey}.
     */
    public static enum SpectrumKey {
        // Letters, by matrix row and column
        A(1, 0), B(7, 4), C(0, 3), D(1, 2), E(2, 2), F(1, 3), G(1, 4),
        H(6, 4), I(5, 2), J(6, 3), K(6, 2), L(6, 1), M(7, 2), N(7, 3),
        O(5, 1), P(5, 0), Q(2, 0), R(2, 3), S(1, 1), T(2, 4), U(5, 3),
        V(0, 4), W(2, 1), X(0, 2), Y(5, 4), Z(0, 1),
        // Digits
        DIG0(4, 0), DIG1(3, 0), DIG2(3, 1), DIG3(3, 2), DIG4(3, 3),
        DIG5(3, 4), DIG6(4, 4), DIG7(4, 3), DIG8(4, 2), DIG9(4, 1),
        // Modifiers and special keys
        SPACE(7, 0), ENTER(6, 0), CAPS_SHIFT(0, 0), SYMBOL_SHIFT(7, 1),
        // Cursor keys, resolved to CAPS SHIFT plus a number key
        LEFT, RIGHT, UP, DOWN;

        /** Matrix row of the key, or {@code -1} for cursor keys. */
        public final int row;
        /** Matrix column (bit) of the key, or {@code -1} for cursor keys. */
        public final int column;

        SpectrumKey(int row, int column) {
            this.row = row;
            this.column = column;
        }

        SpectrumKey() {
            this.row = -1;
            this.column = -1;
        }

        /** Returns {@code true} for the four cursor keys. */
        public boolean isCursor() {
            return row < 0;
        }

        /**
         * Resolves a single letter or digit to its Spectrum key.
         *
         * @param c an ASCII letter or digit
         * @return the matching key, or {@code null} if {@code c} is not a letter or digit
         */
        public static SpectrumKey fromChar(char c) {
            char upper = Character.toUpperCase(c);
            if (upper >= 'A' && upper <= 'Z') {
                return valueOf(String.valueOf(upper));
            }
            if (upper >= '0' && upper <= '9') {
                return valueOf("DIG" + upper);
            }
            return null;
        }
    }

    public static enum JoystickModel {

        NONE, KEMPSTON, SINCLAIR1, SINCLAIR2, CURSOR, FULLER
    };

    private final int rowKey[] = new int[8];
    private int sjs1, sjs2;
    private boolean shiftPressed, mapPCKeys;
    private int kempston, fuller;
    private long resetGeneration;
    private JoystickModel joystickModel, shadowJoystick;
    private final JoystickRaw joystick1, joystick2;
    private boolean rzxEnabled = false;

    /*
     * Spectrum Keyboard Map
     *
     * PORT  |  BIT 4   3   2   1   0
     * -----------------------------------------
     * 254 (FEh)    V   C   X   Z   CAPS
     * -----------------------------------------
     * 253 (FDh)    G   F   D   S   A
     * -----------------------------------------
     * 251 (FBh)    T   R   E   W   Q
     * -----------------------------------------
     * 247 (F7h)    5   4   3   2   1
     * -----------------------------------------
     * 239 (EFh)    6   7   8   9   0
     * -----------------------------------------
     * 223 (FDh)    Y   U   I   O   P
     * -----------------------------------------
     * 191 (BFh)    H   J   K   L   ENTER
     * -----------------------------------------
     * 127 (7Fh)    B   N   M   SYM BREAK/SPACE
     * -----------------------------------------
     * 
     */
    private static final int KEY_PRESSED_BIT0 = 0xfe;
    private static final int KEY_PRESSED_BIT1 = 0xfd;
    private static final int KEY_PRESSED_BIT2 = 0xfb;
    private static final int KEY_PRESSED_BIT3 = 0xf7;
    private static final int KEY_PRESSED_BIT4 = 0xef;
    private static final int KEY_PRESSED_BIT7 = 0x7f;  // for Fuller fire button
    private static final int KEY_RELEASED_BIT0 = 0x01;
    private static final int KEY_RELEASED_BIT1 = 0x02;
    private static final int KEY_RELEASED_BIT2 = 0x04;
    private static final int KEY_RELEASED_BIT3 = 0x08;
    private static final int KEY_RELEASED_BIT4 = 0x10;
    private static final int KEY_RELEASED_BIT5 = 0x20; // for Kempston fire button 2
    private static final int KEY_RELEASED_BIT6 = 0x40; // for Kempston fire button 3
    private static final int KEY_RELEASED_BIT7 = 0x80; // for Fuller fire button

    public Keyboard(configuration.KeyboardJoystickType config, JoystickRaw joy1, JoystickRaw joy2) {
        reset();
        setJoystickModel(config.getJoystickModel());
        mapPCKeys = config.isMapPCKeys();
        rzxEnabled = config.isRecreatedZX();
        joystick1 = joy1;
//        if (joystick1 != null) {
//            joystick1.addButtonListener(null);
//        }
        joystick2 = joy2;
    }

    public final void reset() {
        Arrays.fill(rowKey, 0xff);
        shiftPressed = false;
        kempston = 0;
        sjs1 = sjs2 = fuller = 0xff;
        resetGeneration++;
    }

    /**
     * Monotonically increasing counter bumped on every {@link #reset()}. The GUI key adapter
     * compares it against the value it last saw to flush its pending PC-key-mapping event buffer,
     * reproducing the buffer reset the legacy key-event handler performed inside {@code reset()}.
     */
    public long getResetGeneration() {
        return resetGeneration;
    }

    /**
     * Applies a synthetic key press or release directly to the keyboard matrix,
     * without synthesizing AWT events. Used for headless input (MCP mode).
     *
     * @param key the Spectrum key to apply
     * @param pressed {@code true} to press the key, or {@code false} to release it
     */
    public void setSpectrumKey(SpectrumKey key, boolean pressed) {
        if (key == SpectrumKey.CAPS_SHIFT) {
            // Mirror the GUI listener: CAPS SHIFT tracks the shiftPressed state.
            if (pressed) {
                rowKey[0] &= KEY_PRESSED_BIT0;
                shiftPressed = true;
            } else if (shiftPressed) {
                rowKey[0] |= KEY_RELEASED_BIT0;
                shiftPressed = false;
            }
            return;
        }
        if (key.isCursor()) {
            setCursorKey(key, pressed);
            return;
        }
        int mask = 0x01 << key.column;
        if (pressed) {
            rowKey[key.row] &= ~mask;
        } else {
            rowKey[key.row] |= mask;
        }
    }

    /**
     * Cursor keys map to CAPS SHIFT plus the matching number key on the matrix,
     * matching the keyboard scanning used when no joystick is attached (MCP mode).
     */
    private void setCursorKey(SpectrumKey cursorKey, boolean pressed) {
        int row;
        int column;
        switch (cursorKey) {
            case LEFT -> { row = 3; column = 4; }   // 5
            case RIGHT -> { row = 4; column = 2; }  // 8
            case UP -> { row = 4; column = 3; }     // 7
            case DOWN -> { row = 4; column = 4; }   // 6
            default -> throw new IllegalArgumentException("Not a cursor key: " + cursorKey);
        }
        int keyMask = 0x01 << column;
        if (pressed) {
            if (!shiftPressed) {
                rowKey[0] &= KEY_PRESSED_BIT0; // CAPS SHIFT
            }
            rowKey[row] &= ~keyMask;
        } else {
            if (!shiftPressed) {
                rowKey[0] |= KEY_RELEASED_BIT0; // CAPS SHIFT
            }
            rowKey[row] |= keyMask;
        }
    }

    public final JoystickModel getJoystickModel() {
        return joystick1 == null ? joystickModel : shadowJoystick;
    }

    public final void setJoystickModel(JoystickModel model) {
        kempston = 0;
        sjs1 = sjs2 = fuller = 0xff;

        if (joystick1 != null) {
            shadowJoystick = model;

            switch (shadowJoystick) {
                case SINCLAIR1:
                    joystickModel = joystick2 == null ? JoystickModel.SINCLAIR2 : JoystickModel.NONE;
                    break;
                case SINCLAIR2:
                    joystickModel = joystick2 == null ? JoystickModel.SINCLAIR1 : JoystickModel.NONE;
                    break;
                default:
                    joystickModel = JoystickModel.NONE;
            }
        } else {
            joystickModel = model;
            shadowJoystick = JoystickModel.NONE;
        }
    }

    public final void setJoystickModel(int model) {
        switch (model) {
            case 1:
                setJoystickModel(JoystickModel.KEMPSTON);
                break;
            case 2:
                setJoystickModel(JoystickModel.SINCLAIR1);
                break;
            case 3:
                setJoystickModel(JoystickModel.SINCLAIR2);
                break;
            case 4:
                setJoystickModel(JoystickModel.CURSOR);
                break;
            case 5:
                setJoystickModel(JoystickModel.FULLER);
                break;
            default:
                setJoystickModel(JoystickModel.NONE);
        }
    }

    public boolean isMapPCKeys() {
        return mapPCKeys;
    }

    public void setMapPCKeys(boolean state) {
        mapPCKeys = state;
        shiftPressed = false;
    }

    public boolean isRZXEnabled() {
        return rzxEnabled;
    }

    public void setRZXEnabled(boolean state) {
        rzxEnabled = state;
    }

    public int readKempstonPort() {
        if (joystick1 == null) {
            return kempston;
        }

        // Standard Kempston Port
//        int state = joystick1.getButtonMask();
//        if (state == 0) {
//            return 0x00;
//        }
//
        int buttons = 0;
//        if ((state & 0x20) != 0) {
//            buttons |= KEY_RELEASED_BIT0; // Kempston Right
//        }
//        if ((state & 0x80) != 0) {
//            buttons |= KEY_RELEASED_BIT1; // Kempston Left
//        }
//        if ((state & 0x40) != 0) {
//            buttons |= KEY_RELEASED_BIT2; // Kempston Down
//        }
//        if ((state & 0x10) != 0) {
//            buttons |= KEY_RELEASED_BIT3; // Kempston Up
//        }
//        if ((state & 0x6000) != 0) {
//            buttons |= KEY_RELEASED_BIT4; // Kempston Fire
//        }
//        if ((state & 0x8000) != 0) {
//            buttons |= KEY_RELEASED_BIT5; // Kempston Fire 2
//        }
//        if ((state & 0x1000) != 0) {
//            buttons |= KEY_RELEASED_BIT6; // Kempston Fire 3
//        }
        int coord = joystick1.getAxisValue(0);
        if (coord > 24575) {
            buttons |= KEY_RELEASED_BIT0; // Kempston Right
        } else if (coord < -24575) {
            buttons |= KEY_RELEASED_BIT1; // Kempston Left
        }

        coord = joystick1.getAxisValue(1);
        if (coord > 24575) {
            buttons |= KEY_RELEASED_BIT2; // Kempston Down
        } else if (coord < -24575) {
            buttons |= KEY_RELEASED_BIT3; // Kempston Up
        }

        int state = joystick1.getButtonMask();
        if (state == 0) {
            return buttons;
        }

        if ((state & 0x6000) != 0) {
            buttons |= KEY_RELEASED_BIT4; // Kempston Fire
        }
        if ((state & 0x8000) != 0) {
            buttons |= KEY_RELEASED_BIT5; // Kempston Fire 2
        }
        if ((state & 0x1000) != 0) {
            buttons |= KEY_RELEASED_BIT6; // Kempston Fire 3
        }
        return buttons;
    }

    public int readFullerPort() {
        if (joystick1 == null) {
            return fuller;
        }

        int state = joystick1.getButtonMask();
        if (state == 0)
            return 0xff;

        int buttons = 0xff;
        if ((state & 0x20) != 0) {
            buttons &= KEY_PRESSED_BIT4; // Fuller Right
        }
        if ((state & 0x80) != 0) {
            buttons &= KEY_PRESSED_BIT2; // Fuller Left
        }
        if ((state & 0x40) != 0) {
            buttons &= KEY_PRESSED_BIT1; // Fuller Down
        }
        if ((state & 0x10) != 0) {
            buttons &= KEY_PRESSED_BIT0; // Fuller Up
        }
        if ((state & 0xF000) != 0) {
            buttons &= KEY_PRESSED_BIT7; // Fuller Fire
        }
        return buttons;
    }

    private void joystickToSJS1(int state) {
        sjs1 = 0xff;

        if (state == 0)
            return;

        if ((state & 0x80) != 0) {
            sjs1 &= KEY_PRESSED_BIT4; // Sinclair 2 Left (6)
        }
        if ((state & 0x20) != 0) {
            sjs1 &= KEY_PRESSED_BIT3; // Sinclair 2 Right (7)
        }
        if ((state & 0x40) != 0) {
            sjs1 &= KEY_PRESSED_BIT2; // Sinclair 2 Down (8)
        }
        if ((state & 0x10) != 0) {
            sjs1 &= KEY_PRESSED_BIT1; // Sinclair 2 Up (9)
        }
        if ((state & 0xF000) != 0) {
            sjs1 &= KEY_PRESSED_BIT0; // Sinclair 2 Fire (0)
        }
    }

    private void joystickToSJS2(int state) {
        sjs2 = 0xff;

        if (state == 0)
            return;

        if ((state & 0x80) != 0) {
            sjs2 &= KEY_PRESSED_BIT0; // Sinclair 1 Left (1)
        }
        if ((state & 0x20) != 0) {
            sjs2 &= KEY_PRESSED_BIT1; // Sinclair 1 Right (2)
        }
        if ((state & 0x40) != 0) {
            sjs2 &= KEY_PRESSED_BIT2; // Sinclair 1 Down (3)
        }
        if ((state & 0x10) != 0) {
            sjs2 &= KEY_PRESSED_BIT3; // Sinclair 1 Up (4)
        }
        if ((state & 0xF000) != 0) {
            sjs2 &= KEY_PRESSED_BIT4; // Sinclair 1 Fire (5)
        }
    }

    private void joystickToCursor() {
        sjs1 = sjs2 = 0xff;

        int state = joystick1.getButtonMask();
        if (state == 0)
            return;

        if ((state & 0x80) != 0) {
            sjs2 &= KEY_PRESSED_BIT4; // Cursor Left (5)
        }
        if ((state & 0x20) != 0) {
            sjs1 &= KEY_PRESSED_BIT2; // Cursor Right (8)
        }
        if ((state & 0x40) != 0) {
            sjs1 &= KEY_PRESSED_BIT4; // Cursor Down (6)
        }
        if ((state & 0x10) != 0) {
            sjs1 &= KEY_PRESSED_BIT3; // Cursor Up (7)
        }
        if ((state & 0xF000) != 0) {
            sjs1 &= KEY_PRESSED_BIT0; // Cursor Fire (0)
        }
    }

    public int readKeyboardPort(int port, boolean mapJoysticks) {
        int keys = 0xff;
        int res = port >>> 8;

        // When a second joystick is present:
        // - If J1 is emulating Kempston, J2 emulates Sinclair1
        // - If J1 is emulating Sinclair1, J2 emulates Sinclair2
        // - If J1 is emulating Sinclair2, J2 emulates Sinclair1
        if (mapJoysticks && joystick1 != null) {
            switch (shadowJoystick) {
                case KEMPSTON:
                    if (joystick2 != null && res == 0xef)
                        joystickToSJS1(joystick2.getButtonMask());
                    break;
                case SINCLAIR1:
                    if (res == 0xef)
                        joystickToSJS1(joystick1.getButtonMask());
                    if (joystick2 != null && res == 0xf7)
                        joystickToSJS2(joystick2.getButtonMask());
                    break;
                case SINCLAIR2:
                    if (res == 0xf7)
                        joystickToSJS2(joystick1.getButtonMask());
                    if (joystick2 != null && res == 0xef)
                        joystickToSJS1(joystick2.getButtonMask());
                    break;
                case CURSOR:
                    joystickToCursor();
                    break;
            }
        }

//        if (rzxEnabled) {
//            rowKey[0] &= rowKey[0];
//            rowKey[1] &= rowKey[1];
//            rowKey[2] &= rowKey[2];
//            rowKey[3] &= rowKey[3];
//            rowKey[4] &= rowKey[4];
//            rowKey[5] &= rowKey[5];
//            rowKey[6] &= rowKey[6];
//            rowKey[7] &= rowKey[7];
//        }

//        System.out.println(String.format("readKeyboardPort: %04X, %02x, %02x", port, sjs1, sjs2));
        switch (res) {
            case 0x7f: // SPACE to 'B' row
                return rowKey[7];
            case 0xbf: // ENTER to 'H' row
                return rowKey[6];
            case 0xdf: // 'P' to 'Y' row
                return rowKey[5];
            case 0xef: // '0' to '6' row
                return rowKey[4] & sjs1;
            case 0xf7: // '1' to '5' row
                return rowKey[3] & sjs2;
            case 0xfb: // 'Q' to 'T' row
                return rowKey[2];
            case 0xfd: // 'A' to 'G' row
                return rowKey[1];
            case 0xfe: //  'SHIFT' to 'V' row
                return rowKey[0];
            default:    // reading more than a row
                res = ~res & 0xff;
                for (int row = 0, mask = 0x01; row < 8; row++, mask <<= 1) {
                    if ((res & mask) != 0) {
                        keys &= rowKey[row];
                    }
                }
        }
        return keys;
    }

    /**
     * Presses the raw matrix bit for a key, without the cursor-key resolution or CAPS SHIFT
     * tracking that {@link #setSpectrumKey} applies. Used to build key chords (for example
     * CAPS SHIFT plus a letter) from the GUI key adapter.
     *
     * @param key the key whose matrix bit is pressed
     */
    public void pressKeyBit(SpectrumKey key) {
        rowKey[key.row] &= ~(0x01 << key.column);
    }

    /**
     * Releases the raw matrix bit for a key, without the cursor-key resolution or CAPS SHIFT
     * tracking that {@link #setSpectrumKey} applies. Used to build key chords (for example
     * CAPS SHIFT plus a letter) from the GUI key adapter.
     *
     * @param key the key whose matrix bit is released
     */
    public void releaseKeyBit(SpectrumKey key) {
        rowKey[key.row] |= (0x01 << key.column);
    }

    /** Whether CAPS SHIFT is currently tracked as pressed. */
    public boolean isShiftPressed() {
        return shiftPressed;
    }

    /**
     * The joystick model used to map arrow keys onto keyboard rows. Unlike
     * {@link #getJoystickModel()}, this is the internally mapped model: with a physical joystick
     * attached, Sinclair 1/2 are swapped or reduced to NONE. The GUI key adapter switches on it
     * exactly as the legacy key-event handler did.
     */
    public JoystickModel getMappedJoystickModel() {
        return joystickModel;
    }

    /**
     * Presses a software Kempston joystick button, for use when no physical joystick is attached.
     * Kempston buttons are active-high in the emulated port.
     *
     * @param bit Kempston port bit: 0 right, 1 left, 2 down, 3 up, 4 fire
     */
    public void pressKempstonButton(int bit) {
        kempston |= 0x01 << bit;
    }

    /** Releases a software Kempston joystick button. See {@link #pressKempstonButton(int)}. */
    public void releaseKempstonButton(int bit) {
        kempston &= ~(0x01 << bit);
    }

    /**
     * Presses a software Fuller joystick button, for use when no physical joystick is attached.
     * Fuller buttons are active-low in the emulated port.
     *
     * @param bit Fuller port bit: 0 up, 1 down, 2 left, 3 right, 7 fire
     */
    public void pressFullerButton(int bit) {
        fuller &= ~(0x01 << bit);
    }

    /** Releases a software Fuller joystick button. See {@link #pressFullerButton(int)}. */
    public void releaseFullerButton(int bit) {
        fuller |= 0x01 << bit;
    }
}