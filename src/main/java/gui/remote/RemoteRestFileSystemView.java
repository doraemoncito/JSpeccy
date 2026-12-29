package gui.remote;

import lombok.extern.slf4j.Slf4j;
import zxinfo.ZxinfoService;
import zxinfo.model.Game;
import zxinfo.model.GameFile;

import javax.swing.*;
import javax.swing.filechooser.FileSystemView;
import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.ResourceBundle;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.RejectedExecutionException;
import java.util.function.Function;
import java.util.stream.Collectors;

/**
 * Exposes ZXInfo's remote catalogue as a read-only virtual filesystem with a root and per-letter directories.
 * Catalogue requests run independently of Swing's file-loading workers and publish a fresh cache snapshot per page.
 *
 * @author jose.hernandez
 */
@Slf4j
public class RemoteRestFileSystemView extends FileSystemView implements AutoCloseable {

    public static final String ALPHABET = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    private final ZxinfoService zxinfoService;

    private static final RemoteRestFile ROOT = new RemoteRestFile("/", "World of Spectrum", null, true, null, null);

    private final Map<String, RemoteRestFile> parentCache;
    // Keep an immutable snapshot per letter so newly received pages can be shown immediately.
    private final Map<Character, List<RemoteRestFile>> gameFileCache = new ConcurrentHashMap<>();
    // Repeated chooser queries for the same folder must not start duplicate catalogue requests.
    private final Set<Character> loadingLetters = ConcurrentHashMap.newKeySet();
    // Letters whose last catalogue request failed, so the chooser can show an error state with Retry
    // instead of an empty list that looks like "no games" (audit finding 16).
    private final Set<Character> failedLetters = ConcurrentHashMap.newKeySet();
    // File chooser loading callbacks can be cancelled, so blocking network work runs independently.
    private final ExecutorService executor = Executors.newVirtualThreadPerTaskExecutor();
    private volatile Runnable refreshAction = () -> { };
    private volatile boolean closed;

    /** Creates the virtual root and alphabet folders used to browse the remote ZXInfo catalogue. */
    public RemoteRestFileSystemView(final ZxinfoService zxinfoService) {

        this.zxinfoService = zxinfoService;

        parentCache = ALPHABET.chars()
                .mapToObj(c -> String.valueOf((char) c))
                .map(letter -> new RemoteRestFile("/" + letter + "/", letter, null, true, null, ROOT))
                .collect(Collectors.toMap(RemoteRestFile::getDescription, Function.identity()));
    }

    /** Registers the action that asks the active picker to display newly cached catalogue pages. */
    public void setRefreshAction(final Runnable refreshAction) {

        this.refreshAction = Objects.requireNonNull(refreshAction);
    }

    /** Reports whether the selected remote letter is currently being downloaded in the background. */
    public boolean isLoading(final File directory) {

        if (directory == null || directory.getPath().equals(ROOT.getPath()) || directory.getName().isEmpty()) {
            return false;
        }

        char letter = Character.toUpperCase(directory.getName().charAt(0));
        return loadingLetters.contains(letter);
    }

    /**
     * Reports whether the last catalogue request for the selected remote letter failed, so the
     * chooser can present an error state with a Retry action instead of an ambiguous empty list.
     *
     * @param directory the selected remote letter directory (or {@code null})
     * @return {@code true} when the letter's last load failed and the cache holds no complete list
     */
    public boolean hasFailed(final File directory) {

        Character letter = letterOf(directory);
        return letter != null && failedLetters.contains(letter);
    }

    /**
     * Clears a failure marker and any partial cache for the letter, then restarts its catalogue
     * request when one is not already running. The chooser calls this from its Retry action.
     *
     * @param directory the selected remote letter directory (or {@code null})
     */
    public void retryLoad(final File directory) {

        Character letter = letterOf(directory);
        if (letter == null) {
            return;
        }
        failedLetters.remove(letter);
        gameFileCache.remove(letter);
        startLoad(letter);
    }

    /** Extracts the upper-case alphabet letter of a remote letter directory, or {@code null}. */
    private static Character letterOf(final File directory) {

        if (directory == null || directory.getPath().equals(ROOT.getPath()) || directory.getName().isEmpty()) {
            return null;
        }
        return Character.toUpperCase(directory.getName().charAt(0));
    }

    /** Starts one catalogue request for the letter when none is in flight. */
    private void startLoad(final char letter) {

        if (loadingLetters.add(letter)) {
            try {
                executor.execute(() -> loadFiles(letter));
            }
            catch (RejectedExecutionException e) {
                loadingLetters.remove(letter);
            }
        }
    }

    @Override
    /** Stops accepting catalogue requests after the remote picker closes without interrupting in-flight requests. */
    public void close() {

        closed = true;
        // Interrupting a synchronous OkHttp call can leak InterruptedException from its connection finder.
        executor.shutdown();
    }

    @Override
    /** Rejects folder creation because the remote catalogue is read-only. */
    public File createNewFolder(final File containingDir) {

        // We cannot create new folders on the remote server as it is intended to be read-only.
        return null;
    }

    @Override
    /** Returns the virtual root displayed when the remote browser is opened. */
    public File getHomeDirectory() {

        return ROOT;
    }

    @Override
    /** Uses the virtual remote root as the default directory for chooser clients. */
    public File getDefaultDirectory() {

        return getHomeDirectory();
    }

    @Override
    /** Identifies the single virtual root so file choosers treat it as a top-level location. */
    public boolean isFileSystemRoot(File dir) {

        return dir != null && dir.equals(ROOT);
    }

    @Override
    /** Returns cached files promptly and starts one asynchronous request when a letter's catalogue is not loaded. */
    public File[] getFiles(final File dir, final boolean useFileHiding) {

        if (dir == null) {
            return new File[0];
        }

        if (dir.getPath().equals(ROOT.getPath())) {
            // Split the list of games alphabetically into groups by the first letter of the name of the game file
            return parentCache.values().toArray(new RemoteRestFile[0]);
        }
        else {
            String name = dir.getName();
            if (name.isEmpty()) {
                return new File[0];
            }

            char letter = Character.toUpperCase(name.charAt(0));
            List<RemoteRestFile> cachedFiles = gameFileCache.get(letter);
            if (cachedFiles != null) {
                return cachedFiles.toArray(File[]::new);
            }

            // Start the fetch once and return promptly; refreshChooser will ask for files as pages arrive.
            startLoad(letter);
            return new File[0];
        }
    }

    /** Fetches all pages for one letter, publishing immutable file snapshots as each page arrives. */
    private void loadFiles(final char letter) {

        ArrayList<RemoteRestFile> files = new ArrayList<>();
        RemoteRestFile parent = parentCache.get(String.valueOf(letter));
        try {
            zxinfoService.getGamesByLetter(letter, games -> {
                // Publish a fresh snapshot after each page so the chooser can display partial results.
                List<RemoteRestFile> pageFiles = games.stream()
                        .flatMap(game -> game.getGameFiles().stream()
                                .map(gamefile -> new RemoteRestFile(gamefile.getPath(),
                                        describeGameFile(game, gamefile), gamefile.getUrl(),
                                        false,
                                        gamefile.getFormat(),
                                        parent)))
                        .toList();
                files.addAll(pageFiles);
                gameFileCache.put(letter, List.copyOf(files));
                refreshChooser();
            });
            gameFileCache.put(letter, List.copyOf(files));
            // Any successful request clears an earlier failure marker, however it was triggered.
            failedLetters.remove(letter);
        }
        catch (RuntimeException e) {
            // A failed request must not look like an empty catalogue: keep whatever partial pages
            // were published, drop an empty cache entry, and mark the letter failed so the chooser
            // can offer Retry (audit finding 16).
            log.error("Unable to load remote games for letter '{}'", letter, e);
            failedLetters.add(letter);
            if (files.isEmpty()) {
                gameFileCache.remove(letter);
            }
        }
        finally {
            // Clear the in-flight marker when loading ends so a later query can retry if the cache is absent.
            loadingLetters.remove(letter);
            refreshChooser();
        }
    }

    /** Builds a row description with the existing title/file details first and available identifying metadata after. */
    private String describeGameFile(final Game game, final GameFile gameFile) {

        StringBuilder description = new StringBuilder(game.getTitle()).append(", ").append(gameFile);
        appendMetadata(description, "metadataFileName", new File(gameFile.getPath()).getName());
        appendMetadata(description, "metadataMachine", game.getMachineType());
        appendMetadata(description, "metadataReleaseDate", game.getReleaseDate());
        appendMetadata(description, "metadataGenre", game.getGenre());
        appendMetadata(description, "metadataAuthors", String.join(", ", game.getAuthors()));
        appendMetadata(description, "metadataPublishers", String.join(", ", game.getPublishers()));
        appendMetadata(description, "metadataSupplementalLanguages",
                String.join(", ", game.getDownloadLanguages()));
        appendMetadata(description, "metadataFileType", gameFile.getType());
        appendMetadata(description, "metadataOrigin", gameFile.getOrigin());
        appendMetadata(description, "metadataEncoding", gameFile.getEncodingScheme());
        appendMetadata(description, "metadataComments", gameFile.getComments());
        return description.toString();
    }

    /**
     * Appends only populated optional values so sparse catalogue records remain concise and readable.
     * The label is looked up in the localized bundle (audit finding 17); the key suffix keeps the
     * lookup short at every call site.
     */
    private void appendMetadata(final StringBuilder description, final String labelKey, final String value) {

        if (value != null && !value.isBlank()) {
            String label = ResourceBundle.getBundle("gui/Bundle", Locale.getDefault())
                    .getString("RemoteRestFileSystemView." + labelKey + ".txt");
            description.append(", ").append(label).append(": ").append(value);
        }
    }

    /** Delivers a refresh request on Swing's event thread while ignoring callbacks after the view is closed. */
    private void refreshChooser() {

        if (!closed) {
            SwingUtilities.invokeLater(() -> {
                if (!closed) {
                    refreshAction.run();
                }
            });
        }
    }

    /** Returns the remote catalogue root as the only filesystem root. */
    @Override
    public File[] getRoots() {

        return new File[]{ROOT};
    }

    /** Uses the catalogue's human-readable description instead of the virtual path as the display name. */
    @Override
    public String getSystemDisplayName(final File file) {

        return (file instanceof RemoteRestFile remoteRestFile)
                ? remoteRestFile.getDescription()
                : super.getSystemDisplayName(file);
    }

    /** Selects the bundled folder or tape icon for remote entries and delegates for ordinary files. */
    @Override
    public Icon getSystemIcon(final File file) {

        if (file instanceof RemoteRestFile remoteRestFile) {
            String imagePath = (remoteRestFile.isDirectory()) ? "/icons/fileopen.png" : "/icons/Akai24x24.png"; // NOI18N
            return new ImageIcon(Objects.requireNonNull(getClass().getResource(imagePath)));
        }
        return super.getSystemIcon(file);
    }

    /** Returns the stored virtual parent for a remote folder, or no parent for a catalogue file. */
    @Override
    public File getParentDirectory(File file) {

        if (!file.isDirectory()) {
            return null;
        }

        return file.getParentFile();
    }

    /** Maps the root path to the shared root object and wraps other paths as virtual directory entries. */
    @Override
    public File createFileObject(String pathname) {

        if (ROOT.getPath().equals(pathname)) {
            return ROOT;
        } else {
            return new RemoteRestFile(pathname, pathname, null, true, null, ROOT);
        }
    }

}
