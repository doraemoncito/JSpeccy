package timemachine;

import java.util.Objects;

/** One RZX frame: Z80 opcode fetches until the next interrupt and recorded IN results. */
public record RzxFrame(int instructionFetches, byte[] inputValues) {

    public RzxFrame {
        if (instructionFetches < 0 || instructionFetches > 0xffff) {
            throw new IllegalArgumentException("RZX instruction fetch count must fit in an unsigned word");
        }
        Objects.requireNonNull(inputValues, "inputValues");
        if (inputValues.length >= 0xffff) {
            throw new IllegalArgumentException("RZX input count must be less than 65535");
        }
        inputValues = inputValues.clone();
    }

    @Override
    public byte[] inputValues() {
        return inputValues.clone();
    }

    byte[] rawInputValues() {
        return inputValues;
    }
}