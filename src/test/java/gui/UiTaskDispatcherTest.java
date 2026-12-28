package gui;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicReference;
import java.util.function.Consumer;
import java.util.function.Supplier;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * Verifies that {@link UiTaskDispatcher} runs background work on the worker executor and applies the
 * result on the UI executor, using recording executors so the two-phase dispatch is deterministic
 * and headless.
 */
class UiTaskDispatcherTest {

    /** Records submitted tasks per executor so tests can drive each phase explicitly. */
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

    @Test
    @DisplayName("Run async runs task on worker then result on UI")
    void runAsyncRunsTaskOnWorkerThenResultOnUi() {
        RecordingExecutor worker = new RecordingExecutor();
        RecordingExecutor ui = new RecordingExecutor();
        UiTaskDispatcher dispatcher = new UiTaskDispatcher(worker, ui);
        AtomicReference<String> delivered = new AtomicReference<>();

        dispatcher.runAsync(() -> "result", delivered::set);

        // The task is queued on the worker; the UI callback is not scheduled until it runs.
        assertEquals(1, worker.pendingCount());
        assertEquals(0, ui.pendingCount());
        assertNull(delivered.get());

        worker.drain().forEach(Runnable::run);
        assertEquals(0, worker.pendingCount());
        assertEquals(1, ui.pendingCount());
        assertNull(delivered.get(), "the result is only delivered once the UI phase runs");

        ui.drain().forEach(Runnable::run);
        assertEquals("result", delivered.get());
    }

    @Test
    @DisplayName("Run async runnable runs task then on done on UI")
    void runAsyncRunnableRunsTaskThenOnDoneOnUi() {
        RecordingExecutor worker = new RecordingExecutor();
        RecordingExecutor ui = new RecordingExecutor();
        UiTaskDispatcher dispatcher = new UiTaskDispatcher(worker, ui);
        List<String> order = new ArrayList<>();

        dispatcher.runAsync(() -> order.add("task"), () -> order.add("done"));

        assertEquals(1, worker.pendingCount());
        assertEquals(0, ui.pendingCount());
        assertTrue(order.isEmpty());

        worker.drain().forEach(Runnable::run);
        assertEquals(List.of("task"), order);
        assertEquals(1, ui.pendingCount());

        ui.drain().forEach(Runnable::run);
        assertEquals(List.of("task", "done"), order);
    }

    @Test
    @DisplayName("Run background runs on worker without UI follow up")
    void runBackgroundRunsOnWorkerWithoutUiFollowUp() {
        RecordingExecutor worker = new RecordingExecutor();
        RecordingExecutor ui = new RecordingExecutor();
        UiTaskDispatcher dispatcher = new UiTaskDispatcher(worker, ui);
        AtomicBoolean ran = new AtomicBoolean(false);

        dispatcher.runBackground(() -> ran.set(true));

        assertEquals(1, worker.pendingCount());
        assertEquals(0, ui.pendingCount());
        assertFalse(ran.get());

        worker.drain().forEach(Runnable::run);
        assertTrue(ran.get());
        assertEquals(0, ui.pendingCount(), "runBackground has no UI follow-up");
    }

    @Test
    @DisplayName("Null arguments are rejected")
    void nullArgumentsAreRejected() {
        Executor direct = Runnable::run;
        UiTaskDispatcher dispatcher = new UiTaskDispatcher(direct, direct);

        assertThrows(NullPointerException.class, () -> new UiTaskDispatcher(null, direct));
        assertThrows(NullPointerException.class, () -> new UiTaskDispatcher(direct, null));
        assertThrows(NullPointerException.class, () -> dispatcher.runBackground(null));
        assertThrows(NullPointerException.class,
                () -> dispatcher.runAsync((Runnable) null, (Runnable) () -> { }));
        assertThrows(NullPointerException.class,
                () -> dispatcher.runAsync((Runnable) () -> { }, (Runnable) null));
        assertThrows(NullPointerException.class,
                () -> dispatcher.runAsync((Supplier<String>) null, (Consumer<String>) value -> { }));
        assertThrows(NullPointerException.class,
                () -> dispatcher.runAsync((Supplier<String>) () -> "x", (Consumer<String>) null));
    }

    @Test
    @DisplayName("Work completes on a real single thread worker")
    void workCompletesOnARealSingleThreadWorker() throws Exception {
        ExecutorService worker = Executors.newSingleThreadExecutor();
        // A direct UI executor applies the callback inline, right after the worker task.
        UiTaskDispatcher dispatcher = new UiTaskDispatcher(worker, Runnable::run);
        CountDownLatch done = new CountDownLatch(1);
        AtomicReference<String> workerThread = new AtomicReference<>();

        dispatcher.runAsync(() -> {
            workerThread.set(Thread.currentThread().getName());
            return "ok";
        }, value -> done.countDown());

        assertTrue(done.await(5, TimeUnit.SECONDS), "the dispatched work should complete");
        worker.shutdown();
        assertNotNull(workerThread.get(), "the task should have run on the worker thread");
    }
}
