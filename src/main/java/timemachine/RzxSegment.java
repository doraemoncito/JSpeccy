package timemachine;

import snapshots.SpectrumState;

import java.util.List;
import java.util.Objects;

/** One consecutive RZX input stream, optionally preceded by the snapshot used to start it. */
public record RzxSegment(SpectrumState initialSnapshot, long tstatesAtStart, List<RzxFrame> frames) {

    public RzxSegment {
        if (tstatesAtStart < 0 || tstatesAtStart > 0xffff_ffffL) {
            throw new IllegalArgumentException("RZX T-state counter must fit in an unsigned DWORD");
        }
        frames = List.copyOf(Objects.requireNonNull(frames, "frames"));
    }
}