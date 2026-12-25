package zxinfo;

import client.ApiException;
import client.api.ZxinfoApi;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import zxinfo.model.Game;
import zxinfo.model.GameFile;

import jakarta.inject.Inject;
import java.io.InterruptedIOException;
import java.net.MalformedURLException;
import java.net.SocketException;
import java.net.URL;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Objects;
import java.util.function.Consumer;

/**
 * @author jose.hernandez
 */
@Service
@Slf4j
public class ZxinfoService {

    private static final String JSON_PATH_HITS = "/hits/hits";  // NOI18N
    private static final String JSON_PATH_SOURCE = "/_source";  // NOI18N
    // ZXInfo v5 caps each response at 100 entries; offset is advanced once per page.
    private static final int PAGE_SIZE = 100;

    private final ObjectMapper objectMapper;
    private final ZxinfoApi zxinfoApi;
    private final String zxDownloadBasePath;

    @Inject
    public ZxinfoService(final ObjectMapper objectMapper, final ZxinfoApi zxinfoApi, final String zxDownloadBasePath) {

        this.objectMapper = objectMapper;
        this.zxinfoApi = zxinfoApi;
        this.zxDownloadBasePath = zxDownloadBasePath;
    }

    public List<Game> getGamesByLetter(char letter) {

        return getGamesByLetter(letter, ignored -> { });
    }

    // Deliver parsed pages as they arrive so the remote chooser need not wait for the full catalogue.
    public List<Game> getGamesByLetter(char letter, final Consumer<List<Game>> pageConsumer) {

        Objects.requireNonNull(pageConsumer);
        ArrayList<Game> gameList = new ArrayList<>();
        try {
            // The first response contains the total hit count needed to determine how many offsets to request.
            JsonNode firstPage = getGamesByLetterPage(letter, 0);
            int total = firstPage.at("/hits/total/value").asInt();
            gameList.ensureCapacity(total);
            addPage(firstPage, gameList, pageConsumer);

            int pageCount = (total + PAGE_SIZE - 1) / PAGE_SIZE;
            for (int page = 1; page < pageCount; page++) {
                JsonNode pageResponse = getGamesByLetterPage(letter, page);
                addPage(pageResponse, gameList, pageConsumer);
            }

            return gameList;
        }
        catch (JsonProcessingException e) {
            log.error("An error was encountered whilst attempting to process a request to retrieve a list of games");
        }
        catch (ApiException e) {
            // A cancelled chooser request may still leave useful pages in gameList; preserve cancellation state.
            if (isInterruptedRequest(e)) {
                Thread.currentThread().interrupt();
            }
            // These statuses commonly reflect temporary or retired upstream routes, not local processing errors.
            else if (e.getCode() == 404 || e.getCode() == 502) {
                log.warn("ZXInfo returned HTTP {} while retrieving games for letter '{}': {}",
                        e.getCode(), letter, e.getMessage());
            }
            else {
                log.error("An error was encountered whilst attempting to retrieve a list of games", e);
            }
        }

        return gameList;
    }

    private boolean isInterruptedRequest(final ApiException exception) {

        // The generated client can wrap cancellation as either an interrupted read or a closed socket.
        for (Throwable cause = exception.getCause(); cause != null; cause = cause.getCause()) {
            if (cause instanceof InterruptedIOException
                    || cause instanceof SocketException && "Closed by interrupt".equals(cause.getMessage())) {
                return true;
            }
        }

        return false;
    }

    private void addPage(final JsonNode page, final ArrayList<Game> gameList, final Consumer<List<Game>> pageConsumer) {

        ArrayList<Game> pageGames = new ArrayList<>();
        addGames(page, pageGames);
        // Pass a page-sized copy to the UI while retaining the same entries in the aggregate return value.
        pageConsumer.accept(List.copyOf(pageGames));
        gameList.addAll(pageGames);
    }

    private void addGames(final JsonNode hits, final ArrayList<Game> gameList) {

        hits.at(JSON_PATH_HITS).elements().forEachRemaining(hit -> {

            // We will only list games that are available for download
            JsonNode source = hit.at(JSON_PATH_SOURCE);
            boolean isAvailable = "Available".equals(getText(source, "availability"));
            String machineType = getText(source, "machineType");

            if (isAvailable && isSupportedMachineType(machineType)) {
                Game.GameBuilder gameBuilder = Game.aGame()
                        .withId(hit.get("_id").asText())
                        .withTitle(getText(source, "title"))
                        .withMachineType(machineType)
                        .withReleaseDate(getReleaseDate(source))
                        .withGenre(getGenre(source));

                addCredits(source.path("authors"), gameBuilder::withAuthor, true);
                LinkedHashSet<String> publishers = new LinkedHashSet<>();
                addCredits(source.path("publishers"), publishers::add, false);

                LinkedHashSet<String> downloadLanguages = new LinkedHashSet<>();
                source.path("additionalDownloads").elements().forEachRemaining(download -> {
                    String language = getText(download, "language");
                    if (language != null) {
                        downloadLanguages.add(language);
                    }
                });
                downloadLanguages.forEach(gameBuilder::withDownloadLanguage);

                JsonNode releases = source.path("releases");
                releases.elements().forEachRemaining(release -> {
                    addCredits(release.path("publishers"), publishers::add, false);
                    release.path("files").elements().forEachRemaining(file -> {
                        String format = file.get("format").asText();
                        if (isSupportedFormat(format)) {
                            String path = file.get("path").asText();
                            String spec = zxDownloadBasePath + path;
                            try {
                                URL url = new URL(spec);
                                gameBuilder.withGameFile(GameFile.aGameFile()
                                        .withFormat(format)
                                        .withPath(path)
                                        .withUrl(url)
                                        .withSize(file.get("size").asInt())
                                        .withType(getText(file, "type"))
                                        .withOrigin(getText(file, "origin"))
                                        .withComments(getText(file, "comments"))
                                        .withEncodingScheme(getText(file, "encodingScheme"))
                                        .build());
                            }
                            catch (MalformedURLException e) {
                                log.error("An invalid URL was encountered whilst attempting to create a game file object: '{}'", spec);
                            }
                        }
                    });
                });

                publishers.forEach(gameBuilder::withPublisher);

                Game game = gameBuilder.build();
                if (!game.getGameFiles().isEmpty()) {
                    gameList.add(game);
                }

            }
        });
    }

    /** Adds readable contributor names while retaining country and, for creators, role context when supplied. */
    private void addCredits(final JsonNode credits, final Consumer<String> creditConsumer, final boolean includeRole) {

        credits.elements().forEachRemaining(credit -> {
            String name = getText(credit, "name");
            if (name != null) {
                ArrayList<String> details = new ArrayList<>();
                String role = includeRole ? getText(credit, "type") : null;
                String country = getText(credit, "country");
                if (role != null) {
                    details.add(role);
                }
                if (country != null) {
                    details.add(country);
                }
                creditConsumer.accept(details.isEmpty() ? name : name + " (" + String.join(", ", details) + ")");
            }
        });
    }

    /** Returns the entry's original release date in year-first order, preserving any available partial date. */
    private String getReleaseDate(final JsonNode source) {

        String year = getText(source, "originalYearOfRelease");
        String month = getText(source, "originalMonthOfRelease");
        String day = getText(source, "originalDayOfRelease");
        if (month != null && month.matches("\\d{1,2}")) {
            month = String.format("%02d", Integer.parseInt(month));
        }
        if (day != null && day.matches("\\d{1,2}")) {
            day = String.format("%02d", Integer.parseInt(day));
        }

        ArrayList<String> dateParts = new ArrayList<>();
        if (year != null) {
            dateParts.add(year);
        }
        if (month != null) {
            dateParts.add(month);
        }
        if (day != null) {
            dateParts.add(day);
        }
        return dateParts.isEmpty() ? null : String.join("-", dateParts);
    }

    /** Uses ZXInfo's combined genre label when present and falls back to its type/subtype fields otherwise. */
    private String getGenre(final JsonNode source) {

        String genre = getText(source, "genre");
        if (genre != null) {
            return genre;
        }

        String genreType = getText(source, "genreType");
        String genreSubType = getText(source, "genreSubType");
        if (genreType != null && genreSubType != null) {
            return genreType + ": " + genreSubType;
        }
        return genreType != null ? genreType : genreSubType;
    }

    /** Reads optional textual or numeric metadata without exposing JSON nulls as the word "null". */
    private String getText(final JsonNode source, final String fieldName) {

        JsonNode value = source.get(fieldName);
        if (value == null || value.isNull()) {
            return null;
        }
        String text = value.asText();
        return text.isBlank() ? null : text;
    }

    /** Treats missing machine metadata as unsupported instead of allowing an incomplete entry to abort its page. */
    private boolean isSupportedMachineType(final String machineType) {

        if (machineType == null) {
            return false;
        }

        return switch (machineType) {
            case "ZX-Spectrum 48K", "ZX-Spectrum 128K", "ZX-Spectrum 48K/128K", "ZX-Spectrum 128 +3" -> true;
            default -> false;
        };
    }

    private boolean isSupportedFormat(final String format) {

        return switch (format) {
            case "Tape (TAP)", "Perfect tape (TZX)", "Snapshot (Z80)" -> true;
            default -> false;
        };
    }

    private JsonNode getGamesByLetterPage(final char letter, final int page) throws JsonProcessingException, ApiException {

        var response = zxinfoApi.getGamesByLetter(Character.toString(letter),
                "SOFTWARE", null,
                "compact",
                PAGE_SIZE,
                page,
                null);

        return objectMapper.readValue(response, JsonNode.class);
    }

}
