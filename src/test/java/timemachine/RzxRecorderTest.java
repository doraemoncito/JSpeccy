package timemachine;

import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

class RzxRecorderTest {

    @Test
    void recordsPortValuesAndFetchCountsPerFrame() {
        RzxRecorder recorder = new RzxRecorder(new snapshots.SpectrumState(), 17, 100);
        recorder.recordInput(0x1ff);
        recorder.finishFrame(103);
        recorder.recordInput(0x42);
        RzxRecording recording = recorder.finish(107);

        assertEquals(17, recording.tstatesAtStart());
        assertEquals(2, recording.frames().size());
        assertEquals(3, recording.frames().get(0).instructionFetches());
        assertEquals(4, recording.frames().get(1).instructionFetches());
        assertArrayEquals(new byte[]{(byte) 0xff}, recording.frames().get(0).inputValues());
        assertArrayEquals(new byte[]{0x42}, recording.frames().get(1).inputValues());
    }

    @Test
    void refusesUnsignedWordInputOverflow() {
        RzxRecorder recorder = new RzxRecorder(new snapshots.SpectrumState(), 0, 0);
        for (int input = 0; input < 0xffff; input++) {
            recorder.recordInput(input);
        }

        assertThrows(IllegalStateException.class, () -> recorder.finish(0));
    }

    @Test
    void playbackChecksFrameCountersAndInputOrder() {
        RzxPlayback playback = new RzxPlayback(new RzxRecording(null, 0,
                List.of(new RzxFrame(3, new byte[]{0x11, 0x22}))));
        RzxFrame frame = playback.beginFrame();

        assertEquals(3, frame.instructionFetches());
        assertEquals(0x11, playback.readInput(0));
        assertEquals(0x22, playback.readInput(0));
        playback.finishFrame(3);

        assertEquals("", playback.failure());
        assertNull(playback.beginFrame());
        assertTrue(playback.isComplete());
    }

    @Test
    void playbackExposesMetadataForEveryInputSegment() {
        RzxPlayback playback = new RzxPlayback(new RzxRecording(List.of(
                new RzxSegment(null, 10, List.of(new RzxFrame(1, new byte[0]))),
                new RzxSegment(null, 20, List.of(new RzxFrame(2, new byte[0]))))));

        playback.beginFrame();
        assertEquals(10, playback.takeSegmentStart().tstatesAtStart());
        playback.finishFrame(1);
        playback.beginFrame();
        assertEquals(20, playback.takeSegmentStart().tstatesAtStart());
    }
}