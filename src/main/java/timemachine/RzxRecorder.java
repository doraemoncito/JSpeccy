package timemachine;

import snapshots.SpectrumState;

import java.io.ByteArrayOutputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

/** Captures the initial machine state, instruction-fetch counts, and all CPU port input values. */
public final class RzxRecorder {

    private static final int MAX_RECORDING_FRAMES = 2_000_000;
    private static final long MAX_INPUT_BYTES = 256L * 1024 * 1024;

    private final SpectrumState initialSnapshot;
    private final long tstatesAtStart;
    private final List<RzxFrame> frames = new ArrayList<>();
    private final ByteArrayOutputStream inputValues = new ByteArrayOutputStream();
    private long frameFetchStart;
    private long totalInputBytes;
    private boolean stopped;
    private String failure = "";

    public RzxRecorder(SpectrumState initialSnapshot, long tstatesAtStart, long fetchCount) {
        this.initialSnapshot = Objects.requireNonNull(initialSnapshot, "initialSnapshot");
        if (tstatesAtStart < 0 || tstatesAtStart > 0xffff_ffffL) {
            throw new IllegalArgumentException("RZX T-state counter must fit in an unsigned DWORD");
        }
        this.tstatesAtStart = tstatesAtStart;
        this.frameFetchStart = fetchCount;
    }

    public void recordInput(int value) {
        if (!stopped) {
            if (totalInputBytes >= MAX_INPUT_BYTES) {
                failure = "RZX recording exceeds the supported input-data size limit";
                stopped = true;
                return;
            }
            if (inputValues.size() >= 0xfffe) {
                failure = "An RZX frame cannot contain 65535 or more port reads";
                stopped = true;
                return;
            }
            inputValues.write(value & 0xff);
            totalInputBytes++;
        }
    }

    /** Stores the frame that ended at {@code fetchCount}. */
    public void finishFrame(long fetchCount) {
        if (stopped) {
            return;
        }
        long fetches = fetchCount >= frameFetchStart ? fetchCount - frameFetchStart : fetchCount;
        if (fetches > 0xffff) {
            failure = "An RZX frame cannot contain more than 65535 opcode fetches";
            stopped = true;
            return;
        }
        if (frames.size() >= MAX_RECORDING_FRAMES) {
            failure = "RZX recording exceeds the supported frame-count limit";
            stopped = true;
            return;
        }
        frames.add(new RzxFrame((int) fetches, inputValues.toByteArray()));
        inputValues.reset();
        frameFetchStart = fetchCount;
    }

    /** Finishes the current partial frame and freezes the recording. */
    public RzxRecording finish(long fetchCount) {
        if (!failure.isEmpty()) {
            throw new IllegalStateException(failure);
        }
        if (!stopped) {
            finishFrame(fetchCount);
        }
        stopped = true;
        if (frames.isEmpty()) {
            frames.add(new RzxFrame(0, new byte[0]));
        }
        return new RzxRecording(initialSnapshot, tstatesAtStart, frames);
    }
}