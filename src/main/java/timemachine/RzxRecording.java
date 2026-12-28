package timemachine;

import snapshots.SpectrumState;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

/** Parsed RZX input recording, including snapshots that split multi-load recordings into segments. */
public final class RzxRecording {

    private final List<RzxSegment> segments;
    private final List<RzxFrame> frames;

    public RzxRecording(SpectrumState initialSnapshot, long tstatesAtStart, List<RzxFrame> frames) {
        this(List.of(new RzxSegment(initialSnapshot, tstatesAtStart, frames)));
    }

    public RzxRecording(List<RzxSegment> segments) {
        this.segments = List.copyOf(Objects.requireNonNull(segments, "segments"));
        if (this.segments.isEmpty()) {
            throw new IllegalArgumentException("An RZX recording must contain at least one segment");
        }
        List<RzxFrame> allFrames = new ArrayList<>();
        this.segments.forEach(segment -> allFrames.addAll(segment.frames()));
        frames = List.copyOf(allFrames);
    }

    public SpectrumState initialSnapshot() {
        return segments.getFirst().initialSnapshot();
    }

    public long tstatesAtStart() {
        return segments.getFirst().tstatesAtStart();
    }

    public List<RzxFrame> frames() {
        return frames;
    }

    public List<RzxSegment> segments() {
        return segments;
    }
}