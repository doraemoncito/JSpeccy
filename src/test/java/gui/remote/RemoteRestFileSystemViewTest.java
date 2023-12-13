package gui.remote;

import java.io.File;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicReference;
import java.util.function.Consumer;
import javax.swing.SwingUtilities;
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
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/** Checks the remote virtual filesystem's navigation and asynchronous catalogue loading behavior. */
class RemoteRestFileSystemViewTest {

    /** Returns the virtual parent directory for a remote alphabet folder. */
    @Test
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
            assertEquals("Test game, Tape (TAP), [1], File name: game.tap.zip, Machine: ZX-Spectrum 48K, Release date: 1983, "
                            + "Genre: General: Education, Authors: Chris A. Thornton (Creator, UK), "
                            + "Publishers: Artic Computing Ltd (UK), Supplemental languages: English, "
                            + "File type: Tape image, Origin: Original release (O), Encoding: None, "
                            + "Comments: Verified dump",
                    ((RemoteRestFile) files[0]).getDescription());
            continueLoading.countDown();
            assertTrue(secondPageReceived.await(5, TimeUnit.SECONDS));
            assertTrue(loadingFinished.await(5, TimeUnit.SECONDS));
            assertFalse(fileSystemView.isLoading(letterDirectory));
            files = fileSystemView.getFiles(letterDirectory, false);
            assertEquals(2, files.length);
            assertEquals("Second game, Tape (TAP), [1], File name: second-game.tap.zip",
                    ((RemoteRestFile) files[1]).getDescription());
            verify(zxinfoService).getGamesByLetter(eq('A'), any());
        }
        finally {
            continueLoading.countDown();
        }
    }
}