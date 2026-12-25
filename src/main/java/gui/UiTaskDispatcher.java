package gui;

import java.util.Objects;
import java.util.concurrent.Executor;
import java.util.function.Consumer;
import java.util.function.Supplier;

/**
 * Runs background work on a worker executor and applies the result on the UI executor.
 *
 * <p>The Swing GUI must never perform emulator, file or network work on the UI thread. Menu,
 * toolbar and drag-and-drop handlers submit that work here: the task runs on the worker executor,
 * and its result is delivered back to the UI executor so component updates happen on the EDT. Both
 * executors are injected, so the dispatch behaviour can be exercised headlessly without a UI
 * toolkit.
 *
 * <p>Blocking dialogs (file choosers, exit confirmations) stay on the UI thread — callers show them
 * before dispatching — so only the emulator/file work leaves the EDT.
 */
public final class UiTaskDispatcher {

    private final Executor worker;
    private final Executor ui;

    /**
     * Creates a dispatcher.
     *
     * @param worker executor that runs the background task — a single GUI worker thread in production
     * @param ui     executor that applies results to Swing components — the EDT in production
     */
    public UiTaskDispatcher(Executor worker, Executor ui) {
        this.worker = Objects.requireNonNull(worker, "worker");
        this.ui = Objects.requireNonNull(ui, "ui");
    }

    /** Runs {@code task} on the worker and delivers its result to {@code onDone} on the UI thread. */
    public <T> void runAsync(Supplier<T> task, Consumer<? super T> onDone) {
        Objects.requireNonNull(task, "task");
        Objects.requireNonNull(onDone, "onDone");
        worker.execute(() -> {
            T result = task.get();
            ui.execute(() -> onDone.accept(result));
        });
    }

    /** Runs {@code task} on the worker and then {@code onDone} on the UI thread. */
    public void runAsync(Runnable task, Runnable onDone) {
        Objects.requireNonNull(task, "task");
        Objects.requireNonNull(onDone, "onDone");
        worker.execute(() -> {
            task.run();
            ui.execute(onDone);
        });
    }

    /** Runs {@code task} on the worker with no UI follow-up. */
    public void runBackground(Runnable task) {
        Objects.requireNonNull(task, "task");
        worker.execute(task);
    }
}
