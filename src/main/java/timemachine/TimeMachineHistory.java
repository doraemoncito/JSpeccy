package timemachine;

import snapshots.SpectrumState;

import java.io.ByteArrayOutputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.NavigableMap;
import java.util.Objects;
import java.util.TreeMap;

/** Rolling five-minute input history with machine-state checkpoints for time navigation. */
public final class TimeMachineHistory {

    public static final int FRAMES_PER_SECOND = 50;
    public static final int CHECKPOINT_INTERVAL_FRAMES = FRAMES_PER_SECOND;
    public static final int MAX_HISTORY_FRAMES = 5 * 60 * FRAMES_PER_SECOND;

    private final NavigableMap<Long, RzxFrame> frames = new TreeMap<>();
    private final NavigableMap<Long, Checkpoint> checkpoints = new TreeMap<>();
    private final ByteArrayOutputStream inputValues = new ByteArrayOutputStream();
    private long nextFrameIndex;
    private long cursorFrameIndex;
    private long lastFetchCount;
    private String failure = "";

    public TimeMachineHistory(SpectrumState initialState, long fetchCount) {
        reset(initialState, fetchCount);
    }

    /** Clears the rolling history after loading a new state or selecting different hardware. */
    public void reset(SpectrumState initialState, long fetchCount) {
        Objects.requireNonNull(initialState, "initialState");
        frames.clear();
        checkpoints.clear();
        inputValues.reset();
        nextFrameIndex = 0;
        cursorFrameIndex = 0;
        lastFetchCount = fetchCount;
        failure = "";
        checkpoints.put(0L, new Checkpoint(initialState, initialState.getTstates()));
    }

    /** Adds one live machine port read to the next recorded frame. */
    public void recordInput(int value) {
        if (failure.isEmpty()) {
            if (inputValues.size() >= 0xfffe) {
                failure = "A Time Machine frame exceeded the supported port-read limit";
                return;
            }
            inputValues.write(value & 0xff);
        }
    }

    /** Completes a recorded input frame and periodically stores a complete machine checkpoint. */
    public void finishFrame(long fetchCount, SpectrumState stateAtEnd) {
        Objects.requireNonNull(stateAtEnd, "stateAtEnd");
        if (!failure.isEmpty()) {
            inputValues.reset();
            return;
        }
        if (cursorFrameIndex < nextFrameIndex) {
            truncateAfter(cursorFrameIndex);
        }
        long fetches = fetchCount >= lastFetchCount ? fetchCount - lastFetchCount : fetchCount;
        if (fetches > 0xffff) {
            failure = "A Time Machine frame exceeded the supported instruction-fetch limit";
            inputValues.reset();
            lastFetchCount = fetchCount;
            return;
        }
        frames.put(nextFrameIndex, new RzxFrame((int) fetches, inputValues.toByteArray()));
        inputValues.reset();
        lastFetchCount = fetchCount;
        nextFrameIndex++;
        cursorFrameIndex = nextFrameIndex;
        if (nextFrameIndex % CHECKPOINT_INTERVAL_FRAMES == 0) {
            checkpoints.put(nextFrameIndex, new Checkpoint(stateAtEnd, stateAtEnd.getTstates()));
            trimOldHistory();
        }
    }

    /** Returns whether the current playhead can move to an earlier saved state. */
    public boolean canStepBackward() {
        return checkpoints.lowerKey(cursorFrameIndex) != null;
    }

    /** Returns whether the current playhead can move to a later saved state. */
    public boolean canStepForward() {
        return checkpoints.higherKey(cursorFrameIndex) != null;
    }

    /** Moves back to the preceding checkpoint, preserving the present state for Forward. */
    public SpectrumState stepBackward(SpectrumState currentState) {
        Objects.requireNonNull(currentState, "currentState");
        checkpoints.putIfAbsent(cursorFrameIndex,
                new Checkpoint(currentState, currentState.getTstates()));
        Map.Entry<Long, Checkpoint> previous = checkpoints.lowerEntry(cursorFrameIndex);
        if (previous == null) {
            return null;
        }
        cursorFrameIndex = previous.getKey();
        return previous.getValue().state();
    }

    /** Moves forward to the next saved state, if one is available. */
    public SpectrumState stepForward() {
        Map.Entry<Long, Checkpoint> next = checkpoints.higherEntry(cursorFrameIndex);
        if (next == null) {
            return null;
        }
        cursorFrameIndex = next.getKey();
        return next.getValue().state();
    }

    /** Drops any recorded future after a rewind before live emulation resumes. */
    public void resumeFromCursor(long fetchCount) {
        if (cursorFrameIndex < nextFrameIndex) {
            truncateAfter(cursorFrameIndex);
        }
        lastFetchCount = fetchCount;
        inputValues.reset();
    }

    /** Returns the retained input recording, beginning at its oldest retained checkpoint. */
    public RzxRecording snapshot() {
        if (!failure.isEmpty()) {
            throw new IllegalStateException(failure);
        }
        Map.Entry<Long, Checkpoint> first = checkpoints.firstEntry();
        List<RzxFrame> retainedFrames = new ArrayList<>(frames.subMap(
                first.getKey(), true, nextFrameIndex, false).values());
        if (retainedFrames.isEmpty()) {
            retainedFrames.add(new RzxFrame(0, new byte[0]));
        }
        return new RzxRecording(first.getValue().state(), first.getValue().tstates(), retainedFrames);
    }

    public int retainedFrameCount() {
        return frames.size();
    }

    private void trimOldHistory() {
        if (frames.size() <= MAX_HISTORY_FRAMES) {
            return;
        }
        long desiredStart = nextFrameIndex - MAX_HISTORY_FRAMES;
        Long retainedStart = checkpoints.ceilingKey(desiredStart);
        if (retainedStart == null) {
            return;
        }
        frames.headMap(retainedStart, false).clear();
        checkpoints.headMap(retainedStart, false).clear();
    }

    private void truncateAfter(long frameIndex) {
        frames.tailMap(frameIndex, true).clear();
        checkpoints.tailMap(frameIndex, false).clear();
        nextFrameIndex = frameIndex;
        cursorFrameIndex = frameIndex;
    }

    private record Checkpoint(SpectrumState state, long tstates) {
    }
}