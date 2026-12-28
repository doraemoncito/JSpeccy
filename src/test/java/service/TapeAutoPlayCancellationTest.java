package service;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class TapeAutoPlayCancellationTest {

    @Test
    @DisplayName("Bump returns increasing generations")
    void bumpReturnsIncreasingGenerations() {
        TapeAutoPlayCancellation cancellation = new TapeAutoPlayCancellation();

        long first = cancellation.bump();
        long second = cancellation.bump();

        assertEquals(1L, first);
        assertEquals(2L, second);
        assertEquals(2L, cancellation.current());
    }

    @Test
    @DisplayName("A fresh generation is current until superseded")
    void aFreshGenerationIsCurrentUntilSuperseded() {
        TapeAutoPlayCancellation cancellation = new TapeAutoPlayCancellation();
        long captured = cancellation.bump();

        assertTrue(cancellation.isCurrent(captured));

        cancellation.bump();

        assertFalse(cancellation.isCurrent(captured), "a newer bump supersedes the captured generation");
        assertTrue(cancellation.isCurrent(cancellation.current()));
    }

    @Test
    @DisplayName("Two services sharing one counter see the same generation")
    void twoServicesSharingOneCounterSeeTheSameGeneration() {
        TapeAutoPlayCancellation shared = new TapeAutoPlayCancellation();
        long captured = shared.bump();

        // The MCP tools bump the shared counter (e.g. reset/setModel); a TapeService bootstrap that
        // captured an older generation must observe it as superseded.
        shared.bump();

        assertFalse(shared.isCurrent(captured));
    }
}