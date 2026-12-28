package service;

import java.util.concurrent.atomic.AtomicLong;

/**
 * Single source of truth for cancelling a pending tape auto-play bootstrap.
 *
 * <p>When a tape is loaded with {@code autoLoadTape} enabled, a bounded background thread polls the
 * emulated program counter until the bootstrapped program is far enough along to start playback. Any
 * later tape operation, snapshot load, reset or model switch supersedes that pending bootstrap. Each
 * superseding action bumps this generation counter so the waiting thread — which compares its captured
 * generation against {@link #current()} under the emulator lock — stops polling.
 *
 * <p>The counter is shared by {@link TapeService} (which owns the bootstrap waiter) and the MCP tools
 * (whose {@code loadSnapshot} cancel hook, {@code reset} and {@code setModel} also supersede a pending
 * bootstrap). Bumping must happen while the caller holds the {@code Spectrum} monitor, matching the
 * locking the MCP tools applied before this component existed.
 */
public class TapeAutoPlayCancellation {

    private final AtomicLong generation = new AtomicLong();

    /**
     * Bumps the counter and returns the new generation. Callers capture the returned value and hold
     * the emulator lock while running, so a bootstrap that captured an older generation is superseded.
     *
     * @return the generation value after the bump
     */
    public long bump() {
        return generation.incrementAndGet();
    }

    /** Returns the current generation without bumping it. */
    public long current() {
        return generation.get();
    }

    /**
     * Reports whether {@code candidate} is still the latest generation, i.e. no superseding action has
     * happened since it was captured. A bootstrap waiter stops as soon as this returns {@code false}.
     *
     * @param candidate generation captured when the bootstrap was scheduled
     * @return {@code true} when no newer bump has occurred
     */
    public boolean isCurrent(long candidate) {
        return generation.get() == candidate;
    }
}