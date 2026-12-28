package gui.remote;

import gui.UiLayout;
import gui.UiTaskDispatcher;
import javax.swing.BorderFactory;
import javax.swing.DefaultListCellRenderer;
import javax.swing.JButton;
import javax.swing.JComboBox;
import javax.swing.JComponent;
import javax.swing.JDialog;
import javax.swing.JLabel;
import javax.swing.JList;
import javax.swing.JOptionPane;
import javax.swing.JPanel;
import javax.swing.JProgressBar;
import javax.swing.JScrollPane;
import javax.swing.JTextField;
import javax.swing.ListSelectionModel;
import javax.swing.SwingConstants;
import javax.swing.SwingUtilities;
import javax.swing.event.DocumentEvent;
import javax.swing.event.DocumentListener;
import javax.swing.filechooser.FileNameExtensionFilter;
import java.awt.BorderLayout;
import java.awt.CardLayout;
import java.awt.Component;
import java.awt.Cursor;
import java.awt.Dimension;
import java.awt.FlowLayout;
import java.awt.GridBagConstraints;
import java.awt.GridBagLayout;
import java.awt.Insets;
import java.awt.Rectangle;
import java.awt.Window;
import java.awt.event.MouseAdapter;
import java.awt.event.MouseEvent;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.ResourceBundle;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * Presents remote snapshot files in an append-only list so incoming catalogue pages do not reset selection or scroll.
 * Unlike a native file chooser rescan, list-model additions keep the currently visible rows in place.
 */
public final class RemoteSnapshotChooser extends JDialog {

    /** Selects only ZXInfo downloads whose virtual game-file name has the TZX extension. */
    public static final FileNameExtensionFilter PERFECT_TAPE_FILE_FILTER =
            new FileNameExtensionFilter("Perfect Tape File (*.tzx)", "tzx");

    private static final String GAME_LIST_CARD = "game-list";
    private static final String LOADING_CARD = "loading";
    private static final String ERROR_CARD = "error";

    private final RemoteRestFileSystemView fileSystemView;
    private final UiTaskDispatcher dispatcher;
    private final JComboBox<String> directorySelector = new JComboBox<>();
    private final JComboBox<FileNameExtensionFilter> fileTypeSelector;
    private final JTextField fileNameFilter = new JTextField();
    private final RemoteGameListModel gameListModel = new RemoteGameListModel();
    private final JList<RemoteRestFile> gameList = new JList<>(gameListModel);
    private final JPanel gameListCards = new JPanel(new CardLayout());
    private final LoadingDotsIndicator loadingDotsIndicator = new LoadingDotsIndicator();
    private final JButton openButton = new JButton();
    // Status row under the list: explains a failed (partial) load or an empty filter result and
    // offers Retry when the catalogue request failed (audit findings 16/17).
    private final JPanel statusPanel = new JPanel(new FlowLayout(FlowLayout.CENTER));
    private final JLabel statusLabel = new JLabel();
    private final JButton statusRetryButton = new JButton();
    private final Map<String, RemoteRestFile> directories = new LinkedHashMap<>();
    private final List<RemoteRestFile> currentFiles = new ArrayList<>();
    private final Set<String> currentFilePaths = new HashSet<>();
    private RemoteRestFile initialSelection;
    private File selectedFile;
    private final AtomicBoolean downloadCancelled = new AtomicBoolean();

    /**
     * Creates a modal remote-game picker with a letter selector and the same extension filters as the local picker.
     * The optional initial remote file is selected after its folder's first matching page is displayed.
     *
     * @param dispatcher worker/EDT dispatcher used to keep the (potentially minutes-long) archive
     *                   download off the Swing event thread
     */
    public RemoteSnapshotChooser(final Window owner, final RemoteRestFileSystemView fileSystemView,
                                 final UiTaskDispatcher dispatcher,
                                 final List<FileNameExtensionFilter> fileFilters,
                                 final FileNameExtensionFilter initialFilter,
                                 final RemoteRestFile initialSelection) {

        super(owner, bundle().getString("RemoteSnapshotChooser.titleLabel.txt"),
                ModalityType.APPLICATION_MODAL);
        this.fileSystemView = Objects.requireNonNull(fileSystemView);
        this.dispatcher = Objects.requireNonNull(dispatcher, "dispatcher");
        this.initialSelection = initialSelection;
        List<FileNameExtensionFilter> filters = List.copyOf(fileFilters);
        if (filters.isEmpty()) {
            throw new IllegalArgumentException("At least one remote file filter is required");
        }
        fileTypeSelector = new JComboBox<>(filters.toArray(FileNameExtensionFilter[]::new));
        fileTypeSelector.setSelectedItem(Objects.requireNonNull(initialFilter));

        populateDirectories();
        buildDialogContents();
        installListeners();
        fileSystemView.setRefreshAction(this::refreshCurrentDirectory);
        loadCurrentDirectory();

        setDefaultCloseOperation(DISPOSE_ON_CLOSE);
        setMinimumSize(new Dimension(560, 440));
        pack();
        setLocationRelativeTo(owner);
    }

    /** Shows this modal picker and returns the selected remote file, or {@code null} if the user cancels. */
    public File showDialog() {

        setVisible(true);
        return selectedFile;
    }

    /** Populates the letter selector from the custom filesystem view's fixed root folders. */
    private void populateDirectories() {

        for (File file : fileSystemView.getFiles(fileSystemView.getHomeDirectory(), false)) {
            if (file instanceof RemoteRestFile remoteDirectory && remoteDirectory.isDirectory()) {
                directories.put(remoteDirectory.getDescription(), remoteDirectory);
                directorySelector.addItem(remoteDirectory.getDescription());
            }
        }

        if (initialSelection != null && initialSelection.getParentFile() instanceof RemoteRestFile parent
                && directories.containsKey(parent.getDescription())) {
            directorySelector.setSelectedItem(parent.getDescription());
        }
    }

    /** Lays out the letter and format controls above the scrollable remote-game list and its action buttons. */
    private void buildDialogContents() {

        setLayout(new BorderLayout());
        JPanel content = new JPanel(new BorderLayout(0, 10));
        content.setBorder(BorderFactory.createEmptyBorder(12, 12, 8, 12));

        ResourceBundle bundle = bundle();
        JPanel selectors = new JPanel(new GridBagLayout());
        selectors.setBorder(BorderFactory.createTitledBorder(bundle.getString("RemoteSnapshotChooser.filtersLabel.txt")));
        fileNameFilter.setColumns(24);
        addFilterRow(selectors, 0, bundle.getString("RemoteSnapshotChooser.directoryLabel.txt"), directorySelector);
        addFilterRow(selectors, 1, bundle.getString("RemoteSnapshotChooser.typeLabel.txt"), fileTypeSelector);
        addFilterRow(selectors, 2, bundle.getString("RemoteSnapshotChooser.filenameLabel.txt"), fileNameFilter);
        directorySelector.setRenderer(new DescriptionRenderer());
        fileTypeSelector.setRenderer(new FilterDescriptionRenderer());

        gameList.setSelectionMode(ListSelectionModel.SINGLE_SELECTION);
        gameList.setCellRenderer(new DescriptionRenderer());
        JScrollPane gameListScrollPane = new JScrollPane(gameList);
        gameListScrollPane.setBorder(BorderFactory.createEmptyBorder());
        gameListScrollPane.setPreferredSize(new Dimension(520, 300));
        gameListCards.add(gameListScrollPane, GAME_LIST_CARD);
        gameListCards.add(loadingDotsIndicator, LOADING_CARD);
        gameListCards.add(buildErrorCard(), ERROR_CARD);
        JPanel gameListPanel = new JPanel(new BorderLayout());
        gameListPanel.setBorder(BorderFactory.createTitledBorder(
                bundle.getString("RemoteSnapshotChooser.availableGamesLabel.txt")));
        UiLayout.flattenSectionBorders(selectors);
        UiLayout.flattenSectionBorders(gameListPanel);
        gameListPanel.add(gameListCards, BorderLayout.CENTER);
        gameListPanel.add(buildStatusRow(), BorderLayout.SOUTH);

        content.add(selectors, BorderLayout.NORTH);
        content.add(gameListPanel, BorderLayout.CENTER);

        JButton cancelButton = new JButton(bundle.getString("RemoteSnapshotChooser.cancelButton.text"));
        openButton.setText(bundle.getString("RemoteSnapshotChooser.openButton.text"));
        JPanel buttons = new JPanel(new FlowLayout(FlowLayout.TRAILING));
        buttons.setBorder(BorderFactory.createEmptyBorder(0, 12, 12, 12));
        buttons.add(cancelButton);
        buttons.add(openButton);
        openButton.setEnabled(false);

        add(content, BorderLayout.CENTER);
        add(buttons, BorderLayout.SOUTH);
        cancelButton.addActionListener(event -> dispose());
        openButton.addActionListener(event -> approveSelection());
    }

    /**
     * Builds the card shown when a catalogue request failed and no rows could be displayed, so the
     * failure reads as an error with a Retry action instead of an empty "no games" list
     * (audit finding 16).
     */
    private JComponent buildErrorCard() {

        JPanel errorCard = new JPanel(new BorderLayout(0, 12));
        JLabel errorLabel = new JLabel(
                bundle().getString("RemoteSnapshotChooser.loadError.text"), SwingConstants.CENTER);
        JButton retryButton = new JButton(bundle().getString("RemoteSnapshotChooser.retryButton.text"));
        retryButton.addActionListener(event -> retryCurrentDirectory());
        JPanel retryPanel = new JPanel(new FlowLayout(FlowLayout.CENTER));
        retryPanel.add(retryButton);
        errorCard.add(errorLabel, BorderLayout.CENTER);
        errorCard.add(retryPanel, BorderLayout.SOUTH);
        return errorCard;
    }

    /** Builds the row under the list that reports failed or empty results and hosts the Retry action. */
    private JComponent buildStatusRow() {

        statusRetryButton.setText(bundle().getString("RemoteSnapshotChooser.retryButton.text"));
        statusRetryButton.addActionListener(event -> retryCurrentDirectory());
        statusPanel.add(statusLabel);
        statusPanel.add(statusRetryButton);
        statusPanel.setVisible(false);
        return statusPanel;
    }

    /** Restarts the selected letter's catalogue request after a failure and refreshes the list. */
    private void retryCurrentDirectory() {

        fileSystemView.retryLoad(currentDirectory());
        loadCurrentDirectory();
    }

    /** Returns the remote letter directory currently selected in the picker, or {@code null}. */
    private RemoteRestFile currentDirectory() {

        return directories.get(directorySelector.getSelectedItem());
    }

    /** Resolves the localized GUI bundle with the default locale. */
    private static ResourceBundle bundle() {

        return ResourceBundle.getBundle("gui/Bundle", Locale.getDefault());
    }

    /** Adds a left-aligned label and a horizontally expanding control to one filter row. */
    private void addFilterRow(final JPanel panel, final int row, final String label, final Component control) {

        GridBagConstraints labelConstraints = new GridBagConstraints();
        labelConstraints.gridx = 0;
        labelConstraints.gridy = row;
        labelConstraints.anchor = GridBagConstraints.LINE_START;
        labelConstraints.insets = new Insets(4, 8, 4, 12);
        // Associate the label with its control so screen readers announce it (audit finding 13).
        JLabel filterLabel = new JLabel(label);
        filterLabel.setLabelFor(control);
        panel.add(filterLabel, labelConstraints);

        GridBagConstraints controlConstraints = new GridBagConstraints();
        controlConstraints.gridx = 1;
        controlConstraints.gridy = row;
        controlConstraints.weightx = 1;
        controlConstraints.fill = GridBagConstraints.HORIZONTAL;
        controlConstraints.insets = new Insets(4, 0, 4, 8);
        panel.add(control, controlConstraints);
    }

    /** Connects folder, filter, and selection changes to the corresponding in-place list update. */
    private void installListeners() {

        directorySelector.addActionListener(event -> loadCurrentDirectory());
        fileTypeSelector.addActionListener(event -> applyCurrentFilter());
        gameList.addListSelectionListener(event -> {
            if (!event.getValueIsAdjusting()) {
                updateOpenButton();
            }
        });
        fileNameFilter.getDocument().addDocumentListener(new DocumentListener() {
            /** Reapplies the name filter when the user types another character. */
            @Override
            public void insertUpdate(final DocumentEvent event) {

                applyCurrentFilter();
            }

            /** Reapplies the name filter when the user deletes a character. */
            @Override
            public void removeUpdate(final DocumentEvent event) {

                applyCurrentFilter();
            }

            /** Reapplies the name filter if the document's attributes are changed. */
            @Override
            public void changedUpdate(final DocumentEvent event) {

                applyCurrentFilter();
            }
        });
        gameList.addMouseListener(new MouseAdapter() {
            /** Approves the row under a double-click, using the same path as the Open button. */
            @Override
            public void mouseClicked(final MouseEvent event) {

                if (event.getClickCount() == 2) {
                    selectAndApproveDoubleClickedFile(event);
                }
            }
        });
    }

    /** Clears rows only when the user changes folders, then requests that folder's current cached files. */
    private void loadCurrentDirectory() {

        String selectedLetter = (String) directorySelector.getSelectedItem();
        RemoteRestFile directory = directories.get(selectedLetter);
        currentFiles.clear();
        currentFilePaths.clear();
        gameListModel.replaceFiles(List.of());
        if (directory != null) {
            addAvailableFiles(fileSystemView.getFiles(directory, false));
        }
        updateListState();
    }

    /** Adds newly cached files to the visible list without removing rows or changing its current selection. */
    private void refreshCurrentDirectory() {

        if (!SwingUtilities.isEventDispatchThread()) {
            SwingUtilities.invokeLater(this::refreshCurrentDirectory);
            return;
        }

        String selectedLetter = (String) directorySelector.getSelectedItem();
        RemoteRestFile directory = directories.get(selectedLetter);
        if (directory != null) {
            addAvailableFiles(fileSystemView.getFiles(directory, false));
        }
        updateListState();
    }

    /** Tracks each new path once and appends only entries accepted by both active filters. */
    private void addAvailableFiles(final File[] files) {

        FileNameExtensionFilter filter = getSelectedFileTypeFilter();
        String nameQuery = fileNameFilter.getText();
        List<RemoteRestFile> acceptedFiles = new ArrayList<>();
        for (File file : files) {
            if (file instanceof RemoteRestFile remoteFile && currentFilePaths.add(remoteFile.getPath())) {
                currentFiles.add(remoteFile);
                if (matchesCurrentFilters(remoteFile, filter, nameQuery)) {
                    acceptedFiles.add(remoteFile);
                }
            }
        }

        gameListModel.addFiles(acceptedFiles);
        selectInitialFileIfAvailable();
    }

    /** Rebuilds rows after a deliberate filter change and restores any selection that still matches both filters. */
    private void applyCurrentFilter() {

        RemoteRestFile previousSelection = gameList.getSelectedValue();
        FileNameExtensionFilter filter = getSelectedFileTypeFilter();
        String nameQuery = fileNameFilter.getText();
        gameListModel.replaceFiles(currentFiles.stream()
                .filter(file -> matchesCurrentFilters(file, filter, nameQuery))
                .toList());
        if (previousSelection != null) {
            int selectedIndex = gameListModel.indexOf(previousSelection);
            if (selectedIndex >= 0) {
                gameList.setSelectedIndex(selectedIndex);
            }
        }
        selectInitialFileIfAvailable();
        updateListState();
    }

    /**
     * Selects the list card that matches the catalogue state: animated loading while empty and
     * loading, an error card with Retry when the request failed and nothing could be shown, a
     * status row with Retry for failed partial results, a "no matches" note for an empty filter
     * result, and the plain list otherwise (audit findings 16/17).
     */
    private void updateListState() {

        RemoteRestFile directory = currentDirectory();
        boolean loading = fileSystemView.isLoading(directory);
        boolean failed = fileSystemView.hasFailed(directory);
        int visibleFiles = gameListModel.getSize();
        loadingDotsIndicator.setLoading(loading && visibleFiles == 0);
        CardLayout cards = (CardLayout) gameListCards.getLayout();
        if (failed && visibleFiles == 0) {
            cards.show(gameListCards, ERROR_CARD);
            statusPanel.setVisible(false);
            return;
        }
        cards.show(gameListCards, GAME_LIST_CARD);
        if (failed) {
            statusLabel.setText(bundle().getString("RemoteSnapshotChooser.loadError.text"));
            statusRetryButton.setVisible(true);
            statusPanel.setVisible(true);
        } else if (visibleFiles == 0) {
            statusLabel.setText(bundle().getString("RemoteSnapshotChooser.noMatch.text"));
            statusRetryButton.setVisible(false);
            statusPanel.setVisible(true);
        } else {
            statusPanel.setVisible(false);
        }
    }

    /** Returns the active extension filter selected in the picker. */
    private FileNameExtensionFilter getSelectedFileTypeFilter() {

        return (FileNameExtensionFilter) fileTypeSelector.getSelectedItem();
    }

    /** Checks whether a remote file satisfies the selected extension and case-insensitive name query. */
    private boolean matchesCurrentFilters(final RemoteRestFile file, final FileNameExtensionFilter typeFilter,
                                          final String nameQuery) {

        return typeFilter.accept(file) && matchesFileName(file, nameQuery);
    }

    /** Matches a query against both the remote path's filename and the title shown in the list. */
    static boolean matchesFileName(final RemoteRestFile file, final String nameQuery) {

        String normalizedQuery = Objects.requireNonNullElse(nameQuery, "").strip().toLowerCase(Locale.ROOT);
        if (normalizedQuery.isEmpty()) {
            return true;
        }

        return file.getName().toLowerCase(Locale.ROOT).contains(normalizedQuery)
                || file.getDescription().toLowerCase(Locale.ROOT).contains(normalizedQuery);
    }

    /** Enables and highlights Open only while a remote game is selected. */
    private void updateOpenButton() {

        boolean hasSelection = gameList.getSelectedValue() != null;
        openButton.setEnabled(hasSelection);
        getRootPane().setDefaultButton(hasSelection ? openButton : null);
    }

    /** Selects and approves the row only when the double-click lands inside an actual list cell. */
    private void selectAndApproveDoubleClickedFile(final MouseEvent event) {

        int index = gameList.locationToIndex(event.getPoint());
        Rectangle cellBounds = index < 0 ? null : gameList.getCellBounds(index, index);
        if (cellBounds != null && cellBounds.contains(event.getPoint())) {
            gameList.setSelectedIndex(index);
            approveSelection();
        }
    }

    /** Selects a requested initial file once it has arrived and is visible under the current file filter. */
    private void selectInitialFileIfAvailable() {

        if (initialSelection != null) {
            int selectedIndex = gameListModel.indexOf(initialSelection);
            if (selectedIndex >= 0) {
                gameList.setSelectedIndex(selectedIndex);
                gameList.ensureIndexIsVisible(selectedIndex);
                initialSelection = null;
            }
        }
    }

    /**
     * Saves the selected archive intact and closes the picker only after a complete local copy is
     * available. The transfer itself runs on the shared GUI worker through {@link #dispatcher} so
     * the (potentially minutes-long) network and file I/O never blocks the Swing event thread; a
     * modal progress dialog with a Cancel button keeps the user informed and able to abort.
     */
    private void approveSelection() {

        RemoteRestFile remoteFile = gameList.getSelectedValue();
        if (remoteFile == null) {
            return;
        }
        try {
            Path downloadDirectory = Path.of(System.getProperty("user.home"), "Downloads", "JSpeccy");
            // Never replace a previously downloaded archive silently: confirm first, and treat
            // a dismissed dialog (close button, Escape) as a cancellation.
            Path target = RemoteFileDownloader.targetPath(remoteFile, downloadDirectory);
            if (Files.exists(target) && !confirmOverwrite(target)) {
                return;
            }
            startDownload(remoteFile, downloadDirectory);
        } catch (IOException exception) {
            JOptionPane.showMessageDialog(this,
                    String.format(bundle().getString("RemoteSnapshotChooser.downloadError.text"),
                            exception.getMessage()),
                    bundle().getString("RemoteSnapshotChooser.downloadErrorTitle.text"),
                    JOptionPane.ERROR_MESSAGE);
        }
    }

    /** Shows the busy progress dialog and submits the cancellable download to the GUI worker. */
    private void startDownload(final RemoteRestFile remoteFile, final Path downloadDirectory) {

        downloadCancelled.set(false);
        openButton.setEnabled(false);
        getRootPane().setDefaultButton(null);

        JDialog progressDialog = new JDialog(this,
                ResourceBundle.getBundle("gui/Bundle").getString("JSpeccy.remoteDownloadingTitle.text"),
                ModalityType.APPLICATION_MODAL);
        progressDialog.setDefaultCloseOperation(JDialog.DO_NOTHING_ON_CLOSE);
        progressDialog.setCursor(Cursor.getPredefinedCursor(Cursor.WAIT_CURSOR));

        JLabel messageLabel = new JLabel(String.format(
                ResourceBundle.getBundle("gui/Bundle").getString("JSpeccy.remoteDownloadingMessage.text"),
                remoteFile.getDescription()));
        JProgressBar progressBar = new JProgressBar();
        progressBar.setIndeterminate(true);
        JButton cancelButton = new JButton(
                ResourceBundle.getBundle("gui/Bundle").getString("JSpeccy.remoteDownloadingCancelButton.text"));
        cancelButton.addActionListener(event -> downloadCancelled.set(true));

        JPanel progressContent = new JPanel(new BorderLayout(0, 10));
        progressContent.setBorder(BorderFactory.createEmptyBorder(15, 15, 15, 15));
        progressContent.add(messageLabel, BorderLayout.NORTH);
        progressContent.add(progressBar, BorderLayout.CENTER);
        progressContent.add(cancelButton, BorderLayout.SOUTH);
        progressDialog.setContentPane(progressContent);
        progressDialog.pack();
        progressDialog.setLocationRelativeTo(this);

        dispatcher.runAsync(() -> downloadOutcome(remoteFile, downloadDirectory),
                outcome -> finishDownload(progressDialog, outcome));
        // Blocks the EDT in the modal loop until the worker's result disposes the dialog; the
        // worker thread performs the actual transfer meanwhile.
        progressDialog.setVisible(true);
    }

    /**
     * Runs the download off the EDT, mapping both results and failures to a typed outcome. Every
     * throwable is captured so the worker never completes silently: an unchecked failure would
     * otherwise leave the modal progress dialog open forever.
     */
    private DownloadOutcome downloadOutcome(final RemoteRestFile remoteFile, final Path downloadDirectory) {

        try {
            return new DownloadOutcome(
                    RemoteFileDownloader.download(remoteFile, downloadDirectory, downloadCancelled::get), null);
        } catch (Exception exception) {
            return new DownloadOutcome(null, exception);
        }
    }

    /** Applies the download result on the EDT: close the progress dialog and finish or report. */
    private void finishDownload(final JDialog progressDialog, final DownloadOutcome outcome) {

        progressDialog.dispose();
        openButton.setEnabled(true);
        if (outcome.failure() != null) {
            if (downloadCancelled.get()) {
                // The user aborted deliberately: keep the picker open without an error message.
                return;
            }
            JOptionPane.showMessageDialog(this,
                    String.format(bundle().getString("RemoteSnapshotChooser.downloadError.text"),
                            outcome.failure().getMessage()),
                    bundle().getString("RemoteSnapshotChooser.downloadErrorTitle.text"),
                    JOptionPane.ERROR_MESSAGE);
            return;
        }
        selectedFile = outcome.downloadedFile();
        dispose();
    }

    /** Result of a background download: either the saved local archive or the transfer failure. */
    private record DownloadOutcome(RemoteRestFile downloadedFile, Exception failure) {
    }

    /** Asks before replacing an already downloaded archive; only an explicit Yes replaces it. */
    private boolean confirmOverwrite(final Path target) {

        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle");
        int result = JOptionPane.showConfirmDialog(this,
                String.format(bundle.getString("JSpeccy.remoteOverwriteMessage.text"), target),
                bundle.getString("JSpeccy.remoteOverwriteTitle.text"),
                JOptionPane.YES_NO_OPTION, JOptionPane.WARNING_MESSAGE);
        return gui.ConfirmationResult.fromOptionValue(result).affirmative();
    }

    /** Renders remote file descriptions instead of their URL-like virtual paths. */
    private static final class DescriptionRenderer extends DefaultListCellRenderer {

        /** Displays a human-readable description for a remote file or folder entry. */
        @Override
        public Component getListCellRendererComponent(final JList<?> list, final Object value, final int index,
                                                      final boolean isSelected, final boolean cellHasFocus) {

            super.getListCellRendererComponent(list, value, index, isSelected, cellHasFocus);
            setText(value instanceof RemoteRestFile remoteFile ? remoteFile.getDescription() : String.valueOf(value));
            return this;
        }
    }

    /** Renders a file filter using its configured description rather than its implementation class name. */
    private static final class FilterDescriptionRenderer extends DefaultListCellRenderer {

        /** Displays the configured label for the selected snapshot or tape extension filter. */
        @Override
        public Component getListCellRendererComponent(final JList<?> list, final Object value, final int index,
                                                      final boolean isSelected, final boolean cellHasFocus) {

            super.getListCellRendererComponent(list, value, index, isSelected, cellHasFocus);
            if (value instanceof FileNameExtensionFilter filter) {
                setText(filter.getDescription());
            }
            return this;
        }
    }
}