package gui;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.awt.Rectangle;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * Verifies the repaint coalescing state machine that collapses per-frame emulator invalidations
 * into a single EDT repaint, using a recording scheduler and target so it runs headlessly.
 */
class RepaintCoalescerTest {

    /** Records scheduled flush tasks without running them, so tests drive the flush explicitly. */
    private static final class RecordingExecutor implements Executor {
        private final List<Runnable> tasks = new ArrayList<>();

        @Override
        public synchronized void execute(Runnable command) {
            tasks.add(command);
        }

        synchronized int pendingCount() {
            return tasks.size();
        }

        synchronized List<Runnable> drain() {
            List<Runnable> copy = new ArrayList<>(tasks);
            tasks.clear();
            return copy;
        }
    }

    /** Records every repaint region handed to it; a {@code null} region means "whole surface". */
    private static final class RecordingTarget implements RepaintCoalescer.RepaintTarget {
        private final List<Rectangle> regions = new ArrayList<>();

        @Override
        public synchronized void repaint(Rectangle region) {
            regions.add(region);
        }

        synchronized List<Rectangle> regions() {
            return new ArrayList<>(regions);
        }
    }

    @Test
    @DisplayName("Multiple dirty regions coalesce into a single repaint")
    void multipleDirtyRegionsCoalesceIntoASingleRepaint() {
        RecordingExecutor executor = new RecordingExecutor();
        RecordingTarget target = new RecordingTarget();
        RepaintCoalescer coalescer = new RepaintCoalescer(executor, target);

        coalescer.dirty(new Rectangle(0, 0, 10, 10));
        coalescer.dirty(new Rectangle(20, 20, 10, 10));
        coalescer.dirty(new Rectangle(5, 5, 5, 5));

        // One scheduled flush for the whole burst, holding the union of the regions.
        assertEquals(1, executor.pendingCount());
        assertEquals(new Rectangle(0, 0, 30, 30), coalescer.getPendingRegion());
        assertTrue(coalescer.isFlushScheduled());

        executor.drain().forEach(Runnable::run);

        assertEquals(1, target.regions().size());
        assertEquals(new Rectangle(0, 0, 30, 30), target.regions().get(0));
        assertFalse(coalescer.isFlushScheduled());
        assertNull(coalescer.getPendingRegion());
    }

    @Test
    @DisplayName("Dirty all requests a whole surface repaint")
    void dirtyAllRequestsAWholeSurfaceRepaint() {
        RecordingExecutor executor = new RecordingExecutor();
        RecordingTarget target = new RecordingTarget();
        RepaintCoalescer coalescer = new RepaintCoalescer(executor, target);

        coalescer.dirty(new Rectangle(0, 0, 10, 10));
        coalescer.dirtyAll();

        assertTrue(coalescer.isPendingFull());
        assertNull(coalescer.getPendingRegion(), "a pending full repaint clears the region");
        assertEquals(1, executor.pendingCount());

        executor.drain().forEach(Runnable::run);

        assertEquals(1, target.regions().size());
        assertNull(target.regions().get(0), "null region means repaint everything");
    }

    @Test
    @DisplayName("Dirty after dirty all is subsumed by the full repaint")
    void dirtyAfterDirtyAllIsSubsumedByTheFullRepaint() {
        RecordingExecutor executor = new RecordingExecutor();
        RecordingTarget target = new RecordingTarget();
        RepaintCoalescer coalescer = new RepaintCoalescer(executor, target);

        coalescer.dirtyAll();
        coalescer.dirty(new Rectangle(0, 0, 10, 10));

        assertTrue(coalescer.isPendingFull());
        assertNull(coalescer.getPendingRegion());
        assertEquals(1, executor.pendingCount(), "the full repaint still schedules a single flush");

        executor.drain().forEach(Runnable::run);

        assertEquals(1, target.regions().size());
        assertNull(target.regions().get(0));
    }

    @Test
    @DisplayName("Flush resets state and new dirty schedules again")
    void flushResetsStateAndNewDirtySchedulesAgain() {
        RecordingExecutor executor = new RecordingExecutor();
        RecordingTarget target = new RecordingTarget();
        RepaintCoalescer coalescer = new RepaintCoalescer(executor, target);

        coalescer.dirty(new Rectangle(0, 0, 10, 10));
        executor.drain().forEach(Runnable::run);

        assertFalse(coalescer.isFlushScheduled());
        assertNull(coalescer.getPendingRegion());
        assertEquals(1, target.regions().size());

        coalescer.dirty(new Rectangle(50, 50, 5, 5));
        assertEquals(1, executor.pendingCount(), "a new dirty after a flush schedules a new flush");

        executor.drain().forEach(Runnable::run);

        assertEquals(2, target.regions().size());
        assertEquals(new Rectangle(50, 50, 5, 5), target.regions().get(1));
    }

    @Test
    @DisplayName("Flush without pending work does not repaint")
    void flushWithoutPendingWorkDoesNotRepaint() {
        RecordingExecutor executor = new RecordingExecutor();
        RecordingTarget target = new RecordingTarget();
        RepaintCoalescer coalescer = new RepaintCoalescer(executor, target);

        coalescer.flush();

        assertEquals(0, target.regions().size());
    }

    @Test
    @DisplayName("Dirty rejects null region")
    void dirtyRejectsNullRegion() {
        RepaintCoalescer coalescer = new RepaintCoalescer(command -> { }, new RecordingTarget());

        assertThrows(NullPointerException.class, () -> coalescer.dirty(null));
    }

    @Test
    @DisplayName("Get pending region returns a defensive copy")
    void getPendingRegionReturnsADefensiveCopy() {
        RecordingExecutor executor = new RecordingExecutor();
        RepaintCoalescer coalescer = new RepaintCoalescer(executor, new RecordingTarget());

        coalescer.dirty(new Rectangle(0, 0, 10, 10));
        coalescer.getPendingRegion().translate(1000, 1000);

        assertEquals(new Rectangle(0, 0, 10, 10), coalescer.getPendingRegion(),
                "mutating the returned copy must not touch the internal state");
    }

    @Test
    @DisplayName("Concurrent dirty calls do not lose regions")
    void concurrentDirtyCallsDoNotLoseRegions() throws Exception {
        RecordingExecutor executor = new RecordingExecutor();
        RecordingTarget target = new RecordingTarget();
        RepaintCoalescer coalescer = new RepaintCoalescer(executor, target);

        int threads = 8;
        int perThread = 50;
        ExecutorService pool = Executors.newFixedThreadPool(threads);
        CountDownLatch start = new CountDownLatch(1);
        List<Future<Void>> futures = new ArrayList<>();
        for (int id = 0; id < threads; id++) {
            final int strip = id;
            futures.add(pool.submit(() -> {
                start.await();
                for (int i = 0; i < perThread; i++) {
                    // Each thread marks a distinct non-overlapping vertical strip.
                    coalescer.dirty(new Rectangle(strip * 100, i, 10, 1));
                }
                return null;
            }));
        }
        start.countDown();
        for (Future<Void> future : futures) {
            future.get();
        }
        pool.shutdown();

        // The whole burst schedules a single coalesced flush.
        assertEquals(1, executor.pendingCount());

        executor.drain().forEach(Runnable::run);

        // One repaint covering the union of every strip: x in [0, threads*100), y in [0, perThread).
        assertEquals(1, target.regions().size());
        Rectangle union = target.regions().get(0);
        assertEquals(0, union.x);
        assertEquals(0, union.y);
        assertEquals((threads - 1) * 100 + 10, union.width);
        assertEquals(perThread, union.height);
    }
}
