package timemachine;

import machine.MachineTypes;
import org.junit.jupiter.api.Test;
import snapshots.SpectrumState;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

class TimeMachineHistoryTest {

    @Test
    void movesBetweenCheckpointsAndDiscardsFutureWhenGameplayResumes() {
        TimeMachineHistory history = new TimeMachineHistory(state(0), 100);
        for (int frame = 1; frame <= 55; frame++) {
            history.recordInput(frame);
            history.finishFrame(100 + frame, state(frame));
        }

        assertTrue(history.canStepBackward());
        SpectrumState earlier = history.stepBackward(state(55));
        assertEquals(50, earlier.getTstates());
        assertTrue(history.canStepForward());
        assertEquals(55, history.stepForward().getTstates());

        assertEquals(50, history.stepBackward(state(55)).getTstates());
        history.resumeFromCursor(500);
        history.recordInput(0x42);
        history.finishFrame(501, state(51));

        assertFalse(history.canStepForward());
        RzxRecording recording = history.snapshot();
        assertEquals(51, recording.frames().size());
        assertEquals(0x42, recording.frames().getLast().inputValues()[0] & 0xff);
    }

    @Test
    void retainsAtMostFiveMinutesStartingAtAnAvailableCheckpoint() {
        TimeMachineHistory history = new TimeMachineHistory(state(0), 0);
        for (int frame = 1; frame <= TimeMachineHistory.MAX_HISTORY_FRAMES + 50; frame++) {
            history.finishFrame(frame, state(frame));
        }

        assertEquals(TimeMachineHistory.MAX_HISTORY_FRAMES, history.retainedFrameCount());
        RzxRecording recording = history.snapshot();
        assertEquals(TimeMachineHistory.MAX_HISTORY_FRAMES, recording.frames().size());
        assertNotNull(recording.initialSnapshot());
        assertEquals(50, recording.initialSnapshot().getTstates());
    }

    private static SpectrumState state(int tstates) {
        SpectrumState state = new SpectrumState();
        state.setSpectrumModel(MachineTypes.SPECTRUM48K);
        state.setTstates(tstates);
        return state;
    }
}