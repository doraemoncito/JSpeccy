package timemachine;

import java.util.Objects;

/** Supplies one RZX input frame at a time to the emulator. */
public final class RzxPlayback {

    private final RzxRecording recording;
    private int segmentIndex;
    private int frameIndexInSegment;
    private RzxSegment currentSegment;
    private RzxFrame currentFrame;
    private int inputIndex;
    private boolean segmentStartPending;
    private String failure = "";

    public RzxPlayback(RzxRecording recording) {
        this.recording = Objects.requireNonNull(recording, "recording");
    }

    /** Starts the next frame, returning {@code null} when the recording is exhausted. */
    public RzxFrame beginFrame() {
        while (segmentIndex < recording.segments().size()) {
            currentSegment = recording.segments().get(segmentIndex);
            if (frameIndexInSegment >= currentSegment.frames().size()) {
                segmentIndex++;
                frameIndexInSegment = 0;
                continue;
            }
            if (frameIndexInSegment == 0) {
                segmentStartPending = true;
            }
            currentFrame = currentSegment.frames().get(frameIndexInSegment++);
            inputIndex = 0;
            return currentFrame;
        }
        currentFrame = null;
        currentSegment = null;
        return null;
    }

    /** Returns the snapshot/T-state metadata once when entering each input recording block. */
    public RzxSegment takeSegmentStart() {
        if (!segmentStartPending) {
            return null;
        }
        segmentStartPending = false;
        return currentSegment;
    }

    /** Returns the next recorded port value, noting unexpected extra port reads. */
    public int readInput(int hardwareValue) {
        if (currentFrame == null) {
            fail("The CPU read an input port outside an RZX frame");
            return hardwareValue;
        }
        byte[] inputs = currentFrame.rawInputValues();
        if (inputIndex >= inputs.length) {
            fail("The CPU performed more port reads than the RZX frame records");
            return hardwareValue;
        }
        return inputs[inputIndex++] & 0xff;
    }

    /** Completes the current frame and checks its fetch and input counts. */
    public void finishFrame(int executedFetches) {
        if (currentFrame == null) {
            return;
        }
        if (executedFetches < currentFrame.instructionFetches()) {
            fail("The CPU instruction-fetch count did not match the RZX frame");
        }
        if (inputIndex != currentFrame.rawInputValues().length) {
            fail("The CPU performed fewer port reads than the RZX frame records");
        }
        currentFrame = null;
    }

    public boolean isComplete() {
        return segmentIndex >= recording.segments().size() && currentFrame == null;
    }

    public String failure() {
        return failure;
    }

    public void cancel(String reason) {
        fail(reason);
        currentFrame = null;
    }

    public long tstatesAtStart() {
        return recording.tstatesAtStart();
    }

    private void fail(String message) {
        if (failure.isEmpty()) {
            failure = message;
        }
    }
}