package zxinfo;

import ch.qos.logback.classic.Level;
import ch.qos.logback.classic.Logger;
import ch.qos.logback.classic.spi.ILoggingEvent;
import ch.qos.logback.core.read.ListAppender;
import client.ApiException;
import client.api.ZxinfoApi;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;
import org.slf4j.LoggerFactory;
import zxinfo.model.Game;

import java.io.InterruptedIOException;
import java.net.SocketException;
import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/** Verifies ZXInfo page loading, error handling, and mapping of available catalogue entries. */
class ZxinfoServiceTest {

    // Upstream 404/502 responses are expected catalogue failures and should not produce stack traces.
    @ParameterizedTest
    @DisplayName("Get games by letter logs remote errors as warning and returns empty list")
    @CsvSource({"502, 'Bad Gateway'", "404, 'Not Found'"})
    void getGamesByLetter_logsRemoteErrorsAsWarningAndReturnsEmptyList(int status, String message) throws ApiException {

        ZxinfoApi zxinfoApi = mock(ZxinfoApi.class);
        when(zxinfoApi.getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 0, null))
                .thenThrow(new ApiException(status, message));

        ZxinfoService zxinfoService = new ZxinfoService(new ObjectMapper(), zxinfoApi, "https://worldofspectrum.org");
        Logger logger = (Logger) LoggerFactory.getLogger(ZxinfoService.class);
        ListAppender<ILoggingEvent> appender = new ListAppender<>();
        appender.start();
        logger.addAppender(appender);

        try {
            assertTrue(zxinfoService.getGamesByLetter('A').isEmpty());

            assertEquals(1, appender.list.size());
            ILoggingEvent event = appender.list.getFirst();
            assertEquals(Level.WARN, event.getLevel());
            assertNull(event.getThrowableProxy());
            assertTrue(event.getFormattedMessage().contains(Integer.toString(status)));
            verify(zxinfoApi).getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 0, null);
        }
        finally {
            logger.detachAppender(appender);
            appender.stop();
        }
    }

    // Interrupted network reads are cancellations: keep the fallback result quiet and restore the flag.
    @Test
    @DisplayName("Get games by letter handles interrupted request without logging an error")
    void getGamesByLetter_handlesInterruptedRequestWithoutLoggingAnError() throws ApiException {

        ZxinfoApi zxinfoApi = mock(ZxinfoApi.class);
        when(zxinfoApi.getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 0, null))
                .thenThrow(new ApiException(new InterruptedIOException("thread interrupted")));

        ZxinfoService zxinfoService = new ZxinfoService(new ObjectMapper(), zxinfoApi, "https://worldofspectrum.org");
        Logger logger = (Logger) LoggerFactory.getLogger(ZxinfoService.class);
        ListAppender<ILoggingEvent> appender = new ListAppender<>();
        appender.start();
        logger.addAppender(appender);
        boolean wasInterrupted = Thread.interrupted();

        try {
            assertTrue(zxinfoService.getGamesByLetter('A').isEmpty());

            assertTrue(Thread.currentThread().isInterrupted());
            assertTrue(appender.list.isEmpty());
            verify(zxinfoApi).getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 0, null);
        }
        finally {
            Thread.interrupted();
            if (wasInterrupted) {
                Thread.currentThread().interrupt();
            }
            logger.detachAppender(appender);
            appender.stop();
        }
    }

    // A later-page cancellation must not discard games already fetched successfully.
    @Test
    @DisplayName("Get games by letter returns games fetched before interrupted page")
    void getGamesByLetter_returnsGamesFetchedBeforeInterruptedPage() throws ApiException {

        ZxinfoApi zxinfoApi = mock(ZxinfoApi.class);
        when(zxinfoApi.getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 0, null))
                .thenReturn(entryResponse("1", "First game", 101));
        when(zxinfoApi.getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 1, null))
                .thenThrow(new ApiException(new InterruptedIOException("thread interrupted")));

        ZxinfoService zxinfoService = new ZxinfoService(new ObjectMapper(), zxinfoApi, "https://worldofspectrum.org");
        boolean wasInterrupted = Thread.interrupted();

        try {
            var games = zxinfoService.getGamesByLetter('A');

            assertEquals(1, games.size());
            assertEquals("First game", games.getFirst().getTitle());
            assertTrue(Thread.currentThread().isInterrupted());
            verify(zxinfoApi).getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 0, null);
            verify(zxinfoApi).getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 1, null);
        }
        finally {
            Thread.interrupted();
            if (wasInterrupted) {
                Thread.currentThread().interrupt();
            }
        }
    }

    // OkHttp can report cancellation as a socket closure, so exercise that wrapped-cause form too.
    @Test
    @DisplayName("Get games by letter returns games fetched before socket closed by interrupt without logging an error")
    void getGamesByLetter_returnsGamesFetchedBeforeSocketClosedByInterruptWithoutLoggingAnError() throws ApiException {

        ZxinfoApi zxinfoApi = mock(ZxinfoApi.class);
        when(zxinfoApi.getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 0, null))
                .thenReturn(entryResponse("1", "First game", 101));
        when(zxinfoApi.getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 1, null))
                .thenThrow(new ApiException(new SocketException("Closed by interrupt")));

        ZxinfoService zxinfoService = new ZxinfoService(new ObjectMapper(), zxinfoApi, "https://worldofspectrum.org");
        Logger logger = (Logger) LoggerFactory.getLogger(ZxinfoService.class);
        ListAppender<ILoggingEvent> appender = new ListAppender<>();
        appender.start();
        logger.addAppender(appender);
        boolean wasInterrupted = Thread.interrupted();

        try {
            var games = zxinfoService.getGamesByLetter('A');

            assertEquals(1, games.size());
            assertEquals("First game", games.getFirst().getTitle());
            assertTrue(Thread.currentThread().isInterrupted());
            assertTrue(appender.list.isEmpty());
            verify(zxinfoApi).getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 0, null);
            verify(zxinfoApi).getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 1, null);
        }
        finally {
            Thread.interrupted();
            if (wasInterrupted) {
                Thread.currentThread().interrupt();
            }
            logger.detachAppender(appender);
            appender.stop();
        }
    }

    // Pages are fetched using v5 page offsets and exposed incrementally to the caller.
    @Test
    @DisplayName("Get games by letter fetches all pages using page offsets")
    void getGamesByLetter_fetchesAllPagesUsingPageOffsets() throws ApiException {

        ZxinfoApi zxinfoApi = mock(ZxinfoApi.class);
        when(zxinfoApi.getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 0, null))
                .thenReturn(entryResponse("1", "First game", 101));
        when(zxinfoApi.getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 1, null))
                .thenReturn(entryResponse("2", "Second game", 101));

        ZxinfoService zxinfoService = new ZxinfoService(new ObjectMapper(), zxinfoApi, "https://worldofspectrum.org");

        List<List<Game>> pages = new ArrayList<>();
        var games = zxinfoService.getGamesByLetter('A', pages::add);

        assertEquals(2, games.size());
        assertEquals("First game", games.getFirst().getTitle());
        assertEquals("Second game", games.getLast().getTitle());
        assertEquals(2, pages.size());
        assertEquals("First game", pages.getFirst().getFirst().getTitle());
        assertEquals("Second game", pages.getLast().getFirst().getTitle());
        verify(zxinfoApi).getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 0, null);
        verify(zxinfoApi).getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 1, null);
    }

    /** Verifies catalogue credits, genre/date, supplemental language, and release-file details are mapped. */
    @Test
    @DisplayName("Get games by letter maps metadata that distinguishes similar entries")
    void getGamesByLetter_mapsMetadataThatDistinguishesSimilarEntries() throws ApiException {

        ZxinfoApi zxinfoApi = mock(ZxinfoApi.class);
        when(zxinfoApi.getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 0, null))
                .thenReturn("""
                        {"hits":{"total":{"value":1},"hits":[{"_id":"1","_source":{
                          "availability":"Available","machineType":"ZX-Spectrum 48K","title":"ABC",
                          "originalYearOfRelease":1983,"originalMonthOfRelease":5,"originalDayOfRelease":2,
                          "genreType":"General","genreSubType":"Education",
                          "authors":[{"type":"Creator","name":"Chris A. Thornton","country":"UK"}],
                          "publishers":[{"name":"Artic Computing Ltd","country":"UK"}],
                          "additionalDownloads":[{"language":"English"},{"language":null}],
                          "releases":[{"publishers":[{"name":"Artic Computing Ltd","country":"UK"}],
                            "files":[{"format":"Tape (TAP)","path":"/pub/abc.tap.zip","size":12,
                              "type":"Tape image","origin":"Original release (O)",
                              "encodingScheme":"None","comments":"Verified dump"}]}]
                        }}]}}
                        """);

        ZxinfoService zxinfoService = new ZxinfoService(new ObjectMapper(), zxinfoApi, "https://example.test");

        Game game = zxinfoService.getGamesByLetter('A').getFirst();

        assertEquals("1983-05-02", game.getReleaseDate());
        assertEquals("General: Education", game.getGenre());
        assertEquals(List.of("Chris A. Thornton (Creator, UK)"), game.getAuthors());
        assertEquals(List.of("Artic Computing Ltd (UK)"), game.getPublishers());
        assertEquals(List.of("English"), game.getDownloadLanguages());
        assertEquals("Tape image", game.getGameFiles().getFirst().getType());
        assertEquals("Original release (O)", game.getGameFiles().getFirst().getOrigin());
        assertEquals("None", game.getGameFiles().getFirst().getEncodingScheme());
        assertEquals("Verified dump", game.getGameFiles().getFirst().getComments());
    }

    /** Ensures an incomplete entry with no machine type is skipped without losing valid entries on its page. */
    @Test
    @DisplayName("Get games by letter skips entries without machine type and continues mapping page")
    void getGamesByLetter_skipsEntriesWithoutMachineTypeAndContinuesMappingPage() throws ApiException {

        ZxinfoApi zxinfoApi = mock(ZxinfoApi.class);
        when(zxinfoApi.getGamesByLetter("A", "SOFTWARE", null, "compact", 100, 0, null))
                .thenReturn("""
                        {"hits":{"total":{"value":2},"hits":[
                          {"_id":"missing-machine","_source":{"availability":"Available","title":"Incomplete"}},
                          {"_id":"valid","_source":{"availability":"Available",
                            "machineType":"ZX-Spectrum 48K","title":"Valid game",
                            "releases":[{"files":[{"format":"Tape (TAP)",
                              "path":"/pub/valid.tap.zip","size":12}]}]}}
                        ]}}
                        """);

        ZxinfoService zxinfoService = new ZxinfoService(new ObjectMapper(), zxinfoApi, "https://example.test");

        List<Game> games = zxinfoService.getGamesByLetter('A');

        assertEquals(1, games.size());
        assertEquals("Valid game", games.getFirst().getTitle());
    }

    /** Builds a single supported game response to exercise paging and cancellation behavior. */
    private String entryResponse(String id, String title, int total) {

        return """
                {"hits":{"total":{"value":%d},"hits":[{"_id":"%s","_source":{"availability":"Available","machineType":"ZX-Spectrum 48K","title":"%s","releases":[{"files":[{"format":"Tape (TAP)","path":"/pub/sinclair/games/a/%s.tap.zip","size":1}]}]}}]}}
                """.formatted(total, id, title, id);
    }
}