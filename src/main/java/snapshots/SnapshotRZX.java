package snapshots;

import timemachine.RzxCodec;
import timemachine.RzxRecording;

import java.io.File;

/** RZX input recording file wrapper used by the shared snapshot loader. */
public class SnapshotRZX implements SnapshotFile {

    private RzxRecording recording;

    @Override
    public SpectrumState load(File filename) throws SnapshotException {
        recording = RzxCodec.read(filename);
        return recording.initialSnapshot();
    }

    @Override
    public boolean save(File filename, SpectrumState state) throws SnapshotException {
        throw new SnapshotException("RZX files are created by starting and stopping a Time Machine recording");
    }

    /** Returns the RZX input frames parsed by the most recent {@link #load(File)} call. */
    public RzxRecording getRecording() {
        if (recording == null) {
            throw new IllegalStateException("No RZX file has been loaded");
        }
        return recording;
    }
}