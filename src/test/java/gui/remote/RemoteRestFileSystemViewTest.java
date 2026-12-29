package gui.remote;

import java.io.File;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.List;
import java.util.Locale;
import java.util.ResourceBundle;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;
import java.util.function.Consumer;
import javax.swing.SwingUtilities;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import zxinfo.ZxinfoService;
import zxinfo.model.Game;
import zxinfo.model.GameFile;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotSame;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/** Checks the remote virtual filesystem's navigation and asynchronous catalogue loading behavior. */
class RemoteRestFileSystemViewTest {

    /** Returns the virtual parent directory for a remote alphabet folder. */
    @Test
    @DisplayName("Get parent directory returns remote parent for letter directory")
    void getParentDirectory_returnsRemoteParentForLetterDirectory() {

        RemoteRestFile root = new RemoteRestFile("/", "World of Spectrum", null, true, null, null);
        RemoteRestFile letterDirectory = new RemoteRestFile("/A/", "A", null, true, null, root);
        RemoteRestFileSystemView fileSystemView = new RemoteRestFileSystemView(null);

        try (fileSystemView) {
            File parent = fileSystemView.getParentDirectory(letterDirectory);

            assertSame(root, parent);
        }
    }

    /** Verifies prompt loading, incremental page delivery, and the transition out of the loading state. */
    @Test
    @DisplayName("Get files loads games off caller thread")
    void getFiles_loadsGamesOffCallerThread() throws InterruptedException, MalformedURLException {

        ZxinfoService zxinfoService = mock(ZxinfoService.class);
        CountDownLatch firstPageReceived = new CountDownLatch(1);
        CountDownLatch continueLoading = new CountDownLatch(1);
        CountDownLatch secondPageReceived = new CountDownLatch(1);
        CountDownLatch refreshed = new CountDownLatch(1);
        CountDownLatch loadingFinished = new CountDownLatch(1);
        AtomicBoolean refreshedOnEdt = new AtomicBoolean();
        AtomicReference<Thread> requestThread = new AtomicReference<>();
        URL url = new URL("https://worldofspectrum.org/pub/game.tap.zip");
        GameFile gameFile = GameFile.aGameFile()
                .withPath("/pub/game.tap.zip")
                .withUrl(url)
                .withFormat("Tape (TAP)")
                .withSize(1)
                .withType("Tape image")
                .withOrigin("Original release (O)")
                .withEncodingScheme("None")
                .withComments("Verified dump")
                .build();
        Game game = Game.aGame()
                .withTitle("Test game")
                .withMachineType("ZX-Spectrum 48K")
                .withReleaseDate("1983")
                .withGenre("General: Education")
                .withAuthor("Chris A. Thornton (Creator, UK)")
                .withPublisher("Artic Computing Ltd (UK)")
                .withDownloadLanguage("English")
                .withGameFile(gameFile)
                .build();
        GameFile secondGameFile = GameFile.aGameFile()
                .withPath("/pub/second-game.tap.zip")
                .withUrl(url)
                .withFormat("Tape (TAP)")
                .withSize(1)
                .build();
        Game secondGame = Game.aGame()
                .withTitle("Second game")
                .withGameFile(secondGameFile)
                .build();
        when(zxinfoService.getGamesByLetter(eq('A'), any())).thenAnswer(invocation -> {
            requestThread.set(Thread.currentThread());
            Consumer<List<Game>> pageConsumer = invocation.getArgument(1);
            pageConsumer.accept(List.of(game));
            firstPageReceived.countDown();
            if (!continueLoading.await(5, TimeUnit.SECONDS)) {
                throw new IllegalStateException("Timed out waiting to release the next page");
            }
            pageConsumer.accept(List.of(secondGame));
            secondPageReceived.countDown();
            return List.of(game, secondGame);
        });

        try (RemoteRestFileSystemView fileSystemView = new RemoteRestFileSystemView(zxinfoService)) {
            File letterDirectory = fileSystemView.createFileObject("/A/");
            fileSystemView.setRefreshAction(() -> {
                refreshedOnEdt.set(SwingUtilities.isEventDispatchThread());
                if (!fileSystemView.isLoading(letterDirectory)) {
                    loadingFinished.countDown();
                }
                refreshed.countDown();
            });

            assertEquals(0, fileSystemView.getFiles(letterDirectory, false).length);
            assertTrue(fileSystemView.isLoading(letterDirectory));
            assertTrue(firstPageReceived.await(5, TimeUnit.SECONDS));
            assertTrue(refreshed.await(5, TimeUnit.SECONDS));
            assertTrue(refreshedOnEdt.get());
            assertNotSame(Thread.currentThread(), requestThread.get());
            File[] files = fileSystemView.getFiles(letterDirectory, false);
            assertEquals(1, files.length);
            // The metadata labels come from the localized bundle (audit finding 17), so the
            // expected description is assembled from the same keys the production code reads.
            assertEquals("Test game, Tape (TAP), [1], "
                            + meta("metadataFileName") + ": game.tap.zip, "
                            + meta("metadataMachine") + ": ZX-Spectrum 48K, "
                            + meta("metadataReleaseDate") + ": 1983, "
                            + meta("metadataGenre") + ": General: Education, "
                            + meta("metadataAuthors") + ": Chris A. Thornton (Creator, UK), "
                            + meta("metadataPublishers") + ": Artic Computing Ltd (UK), "
                            + meta("metadataSupplementalLanguages") + ": English, "
                            + meta("metadataFileType") + ": Tape image, "
                            + meta("metadataOrigin") + ": Original release (O), "
                            + meta("metadataEncoding") + ": None, "
                            + meta("metadataComments") + ": Verified dump",
                    ((RemoteRestFile) files[0]).getDescription());
            continueLoading.countDown();
            assertTrue(secondPageReceived.await(5, TimeUnit.SECONDS));
            assertTrue(loadingFinished.await(5, TimeUnit.SECONDS));
            assertFalse(fileSystemView.isLoading(letterDirectory));
            files = fileSystemView.getFiles(letterDirectory, false);
            assertEquals(2, files.length);
            assertEquals("Second game, Tape (TAP), [1], " + meta("metadataFileName") + ": second-game.tap.zip",
                    ((RemoteRestFile) files[1]).getDescription());
            verify(zxinfoService).getGamesByLetter(eq('A'), any());
        }
        finally {
            continueLoading.countDown();
        }
    }

    /** Closing the picker must not interrupt a synchronous OkHttp catalogue request already in progress. */
    @Test
    @DisplayName("Close does not interrupt an in-flight catalogue request")
    void close_doesNotInterruptInFlightCatalogueRequest() throws InterruptedException {

        ZxinfoService zxinfoService = mock(ZxinfoService.class);
        CountDownLatch requestStarted = new CountDownLatch(1);
        CountDownLatch continueLoading = new CountDownLatch(1);
        CountDownLatch requestInterrupted = new CountDownLatch(1);
        when(zxinfoService.getGamesByLetter(eq('A'), any())).thenAnswer(invocation -> {
            requestStarted.countDown();
            try {
                if (!continueLoading.await(5, TimeUnit.SECONDS)) {
                    throw new IllegalStateException("Timed out waiting to release the catalogue request");
                }
            }
            catch (InterruptedException e) {
                requestInterrupted.countDown();
                Thread.currentThread().interrupt();
            }
            return List.of();
        });

        RemoteRestFileSystemView fileSystemView = new RemoteRestFileSystemView(zxinfoService);
        File letterDirectory = fileSystemView.createFileObject("/A/");
        try (fileSystemView) {
            fileSystemView.setRefreshAction(() -> { });

            assertEquals(0, fileSystemView.getFiles(letterDirectory, false).length);
            assertTrue(requestStarted.await(5, TimeUnit.SECONDS));

            fileSystemView.close();
            assertFalse(requestInterrupted.await(250, TimeUnit.MILLISECONDS),
                    "Closing the picker must not interrupt an active catalogue request");

            continueLoading.countDown();
            awaitLoadingFinished(fileSystemView, letterDirectory);
        }
        finally {
            continueLoading.countDown();
        }
    }

    /**
     * A catalogue request that fails before publishing any page must not look like an empty
     * catalogue: the letter is marked failed and no empty cache entry is kept, so the chooser can
     * offer Retry instead of an ambiguous empty list (audit finding 16).
     */
    @Test
    @DisplayName("Get files failure before any page marks letter failed without caching empty")
    void getFiles_failureBeforeAnyPage_marksLetterFailedWithoutCachingEmpty() throws Exception {

        ZxinfoService zxinfoService = mock(ZxinfoService.class);
        AtomicInteger attempts = new AtomicInteger();
        when(zxinfoService.getGamesByLetter(eq('A'), any())).thenAnswer(invocation -> {
            if (attempts.incrementAndGet() == 1) {
                throw new IllegalStateException("catalogue offline");
            }
            return List.of();
        });

        try (RemoteRestFileSystemView fileSystemView = new RemoteRestFileSystemView(zxinfoService)) {
            File letterDirectory = fileSystemView.createFileObject("/A/");
            fileSystemView.setRefreshAction(() -> { });

            assertEquals(0, fileSystemView.getFiles(letterDirectory, false).length);
            awaitLoadingFinished(fileSystemView, letterDirectory);

            assertTrue(fileSystemView.hasFailed(letterDirectory),
                    "a failed request must be distinguishable from an empty catalogue");
            // No empty cache entry: a later query retries instead of serving the failed empty list.
            assertEquals(0, fileSystemView.getFiles(letterDirectory, false).length);
            awaitLoadingFinished(fileSystemView, letterDirectory);
            assertFalse(fileSystemView.hasFailed(letterDirectory),
                    "the retried request succeeded, so the failure marker must be cleared");
            verify(zxinfoService, times(2)).getGamesByLetter(eq('A'), any());
        }
    }

    /**
     * A failure after some pages were published keeps the partial results visible but still marks
     * the letter failed, so the chooser shows the partial list together with an error state and
     * Retry (audit finding 16).
     */
    @Test
    @DisplayName("Get files failure after partial pages keeps partial results and marks failed")
    void getFiles_failureAfterPartialPages_keepsPartialResultsAndMarksFailed() throws Exception {

        ZxinfoService zxinfoService = mock(ZxinfoService.class);
        URL url = new URL("https://worldofspectrum.org/pub/game.tap.zip");
        Game game = Game.aGame()
                .withTitle("Test game")
                .withGameFile(GameFile.aGameFile()
                        .withPath("/pub/game.tap.zip")
                        .withUrl(url)
                        .build())
                .build();
        when(zxinfoService.getGamesByLetter(eq('A'), any())).thenAnswer(invocation -> {
            invocation.<Consumer<List<Game>>>getArgument(1).accept(List.of(game));
            throw new IllegalStateException("second page failed");
        });

        try (RemoteRestFileSystemView fileSystemView = new RemoteRestFileSystemView(zxinfoService)) {
            File letterDirectory = fileSystemView.createFileObject("/A/");
            fileSystemView.setRefreshAction(() -> { });

            assertEquals(0, fileSystemView.getFiles(letterDirectory, false).length);
            awaitLoadingFinished(fileSystemView, letterDirectory);

            assertTrue(fileSystemView.hasFailed(letterDirectory));
            assertEquals(1, fileSystemView.getFiles(letterDirectory, false).length,
                    "partial results published before the failure must stay visible");

            // Retry clears the failure marker and drops the partial cache for a fresh request.
            fileSystemView.retryLoad(letterDirectory);
            assertFalse(fileSystemView.hasFailed(letterDirectory));
            awaitLoadingFinished(fileSystemView, letterDirectory);
            verify(zxinfoService, times(2)).getGamesByLetter(eq('A'), any());
        }
    }

    /** Returns the localized metadata label for the expected catalogue descriptions. */
    private static String meta(final String labelKey) {

        return ResourceBundle.getBundle("gui/Bundle", Locale.getDefault())
                .getString("RemoteRestFileSystemView." + labelKey + ".txt");
    }

    /** Waits until the background catalogue request for the letter is no longer in flight. */
    private static void awaitLoadingFinished(final RemoteRestFileSystemView fileSystemView,
                                             final File letterDirectory) throws InterruptedException {

        long deadline = System.currentTimeMillis() + TimeUnit.SECONDS.toMillis(5);
        while (fileSystemView.isLoading(letterDirectory) && System.currentTimeMillis() < deadline) {
            Thread.sleep(10);
        }
        assertFalse(fileSystemView.isLoading(letterDirectory), "loading must finish within the timeout");
    }
}