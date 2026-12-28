package gui;

import java.awt.Rectangle;
import java.util.Objects;
import java.util.concurrent.Executor;

/**
 * Coalesces repaint requests arriving from the emulation thread into at most one pending UI-thread
 * repaint per frame.
 *
 * <p>The emulator core calls {@link #dirty(Rectangle)} or {@link #dirtyAll()} from its emulation
 * thread whenever a frame region changes. Instead of repainting on every call, this class
 * accumulates the dirty regions — and a whole-screen request — and schedules a single
 * {@link #flush()} through the injected {@link Executor}. When the flush runs (on the UI thread in
 * production) it takes the accumulated region, resets the state and repaints exactly that region,
 * so bursts of per-frame invalidations collapse into one repaint while preserving the rect math the
 * core computes.
 *
 * <p>Both the scheduling {@link Executor} and the {@link RepaintTarget} are injected so the
 * coalescing state machine can be exercised headlessly without a UI toolkit. The scheduler and the
 * target are only ever invoked outside the internal lock, and {@code dirty}/{@code dirtyAll} never
 * block on the UI thread, so a caller that holds the emulator monitor while marking a region dirty
 * never waits on the EDT.
 */
public final class RepaintCoalescer {

    /** Performs the actual repaint for a coalesced region; a {@code null} region means "everything". */
    @FunctionalInterface
    public interface RepaintTarget {
        /**
         * Repaints the given region.
         *
         * @param region the region to repaint, or {@code null} to repaint the whole surface
         */
        void repaint(Rectangle region);
    }

    private final Executor scheduler;
    private final RepaintTarget target;
    private final Object monitor = new Object();

    private Rectangle pendingRegion;
    private boolean pendingFull;
    private boolean flushScheduled;

    /**
     * Creates a coalescer.
     *
     * @param scheduler executor used to schedule {@link #flush()} — the UI thread in production
     * @param target    the surface that performs the actual repaint
     */
    public RepaintCoalescer(Executor scheduler, RepaintTarget target) {
        this.scheduler = Objects.requireNonNull(scheduler, "scheduler");
        this.target = Objects.requireNonNull(target, "target");
    }

    /** Marks the given region dirty and schedules a coalesced flush when none is already pending. */
    public void dirty(Rectangle rect) {
        Objects.requireNonNull(rect, "rect");
        boolean schedule;
        synchronized (monitor) {
            if (pendingFull) {
                // A whole-surface repaint already covers this region.
                return;
            }
            if (pendingRegion == null) {
                pendingRegion = new Rectangle(rect);
            } else {
                pendingRegion.add(rect);
            }
            schedule = !flushScheduled;
            flushScheduled = true;
        }
        if (schedule) {
            scheduler.execute(this::flush);
        }
    }

    /** Requests a whole-surface repaint and schedules a coalesced flush when none is already pending. */
    public void dirtyAll() {
        boolean schedule;
        synchronized (monitor) {
            pendingFull = true;
            pendingRegion = null;
            schedule = !flushScheduled;
            flushScheduled = true;
        }
        if (schedule) {
            scheduler.execute(this::flush);
        }
    }

    /**
     * Takes the accumulated dirty state and repaints it. Invoked by the scheduler — on the UI
     * thread in production — and safe to call from any thread. Regions marked dirty while a flush is
     * running are picked up by the next scheduled flush, so nothing is lost.
     */
    public void flush() {
        Rectangle region;
        boolean full;
        synchronized (monitor) {
            full = pendingFull;
            region = pendingRegion;
            pendingRegion = null;
            pendingFull = false;
            flushScheduled = false;
        }
        if (full) {
            target.repaint(null);
        } else if (region != null) {
            target.repaint(region);
        }
    }

    /** Returns whether a flush is currently scheduled but has not run yet. */
    public boolean isFlushScheduled() {
        synchronized (monitor) {
            return flushScheduled;
        }
    }

    /** Returns whether a whole-surface repaint is pending. */
    public boolean isPendingFull() {
        synchronized (monitor) {
            return pendingFull;
        }
    }

    /** Returns a copy of the pending dirty region, or {@code null} when nothing is pending. */
    public Rectangle getPendingRegion() {
        synchronized (monitor) {
            return pendingRegion == null ? null : new Rectangle(pendingRegion);
        }
    }
}
