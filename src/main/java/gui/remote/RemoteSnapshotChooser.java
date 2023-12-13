package gui.remote;

import javax.swing.BorderFactory;
import javax.swing.DefaultListCellRenderer;
import javax.swing.JButton;
import javax.swing.JComboBox;
import javax.swing.JDialog;
import javax.swing.JLabel;
import javax.swing.JList;
import javax.swing.JOptionPane;
import javax.swing.JPanel;
import javax.swing.JScrollPane;
import javax.swing.JTextField;
import javax.swing.ListSelectionModel;
import javax.swing.SwingUtilities;
import javax.swing.event.DocumentEvent;
import javax.swing.event.DocumentListener;
import javax.swing.filechooser.FileNameExtensionFilter;
import java.awt.BorderLayout;
import java.awt.CardLayout;
import java.awt.Component;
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
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.Set;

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

    private final RemoteRestFileSystemView fileSystemView;
    private final JComboBox<String> directorySelector = new JComboBox<>();
    private final JComboBox<FileNameExtensionFilter> fileTypeSelector;
    private final JTextField fileNameFilter = new JTextField();
    private final RemoteGameListModel gameListModel = new RemoteGameListModel();
    private final JList<RemoteRestFile> gameList = new JList<>(gameListModel);
    private final JPanel gameListCards = new JPanel(new CardLayout());
    private final LoadingDotsIndicator loadingDotsIndicator = new LoadingDotsIndicator();
    private final JButton openButton = new JButton("Open");
    private final Map<String, RemoteRestFile> directories = new LinkedHashMap<>();
    private final List<RemoteRestFile> currentFiles = new ArrayList<>();
    private final Set<String> currentFilePaths = new HashSet<>();
    private RemoteRestFile initialSelection;
    private File selectedFile;

    /**
     * Creates a modal remote-game picker with a letter selector and the same extension filters as the local picker.
     * The optional initial remote file is selected after its folder's first matching page is displayed.
     */
    public RemoteSnapshotChooser(final Window owner, final RemoteRestFileSystemView fileSystemView,
                                 final List<FileNameExtensionFilter> fileFilters,
                                 final FileNameExtensionFilter initialFilter,
                                 final RemoteRestFile initialSelection) {

        super(owner, "Open Remote Game", ModalityType.APPLICATION_MODAL);
        this.fileSystemView = Objects.requireNonNull(fileSystemView);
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

        JPanel selectors = new JPanel(new GridBagLayout());
        selectors.setBorder(BorderFactory.createTitledBorder("Filters"));
        fileNameFilter.setColumns(24);
        addFilterRow(selectors, 0, "Game letter:", directorySelector);
        addFilterRow(selectors, 1, "File type:", fileTypeSelector);
        addFilterRow(selectors, 2, "File name:", fileNameFilter);
        directorySelector.setRenderer(new DescriptionRenderer());
        fileTypeSelector.setRenderer(new FilterDescriptionRenderer());

        gameList.setSelectionMode(ListSelectionModel.SINGLE_SELECTION);
        gameList.setCellRenderer(new DescriptionRenderer());
        JScrollPane gameListScrollPane = new JScrollPane(gameList);
        gameListScrollPane.setBorder(BorderFactory.createEmptyBorder());
        gameListScrollPane.setPreferredSize(new Dimension(520, 300));
        gameListCards.add(gameListScrollPane, GAME_LIST_CARD);
        gameListCards.add(loadingDotsIndicator, LOADING_CARD);
        JPanel gameListPanel = new JPanel(new BorderLayout());
        gameListPanel.setBorder(BorderFactory.createTitledBorder("Available games"));
        gameListPanel.add(gameListCards, BorderLayout.CENTER);

        content.add(selectors, BorderLayout.NORTH);
        content.add(gameListPanel, BorderLayout.CENTER);

        JButton cancelButton = new JButton("Cancel");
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

    /** Adds a left-aligned label and a horizontally expanding control to one filter row. */
    private void addFilterRow(final JPanel panel, final int row, final String label, final Component control) {

        GridBagConstraints labelConstraints = new GridBagConstraints();
        labelConstraints.gridx = 0;
        labelConstraints.gridy = row;
        labelConstraints.anchor = GridBagConstraints.LINE_START;
        labelConstraints.insets = new Insets(4, 8, 4, 12);
        panel.add(new JLabel(label), labelConstraints);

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
        updateLoadingIndicator();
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
        updateLoadingIndicator();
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
        updateLoadingIndicator();
    }

    /** Shows and animates the empty-state card only while the selected directory is still loading. */
    private void updateLoadingIndicator() {

        String selectedLetter = (String) directorySelector.getSelectedItem();
        RemoteRestFile directory = directories.get(selectedLetter);
        boolean showLoading = gameListModel.getSize() == 0 && fileSystemView.isLoading(directory);
        loadingDotsIndicator.setLoading(showLoading);
        CardLayout cards = (CardLayout) gameListCards.getLayout();
        cards.show(gameListCards, showLoading ? LOADING_CARD : GAME_LIST_CARD);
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

    /** Saves the selected archive intact and closes the picker only after a complete local copy is available. */
    private void approveSelection() {

        RemoteRestFile remoteFile = gameList.getSelectedValue();
        if (remoteFile != null) {
            try {
                Path downloadDirectory = Path.of(System.getProperty("user.home"), "Downloads", "JSpeccy");
                selectedFile = RemoteFileDownloader.download(remoteFile, downloadDirectory);
            } catch (IOException exception) {
                JOptionPane.showMessageDialog(this,
                        "Unable to save the complete game archive: " + exception.getMessage(),
                        "Download failed", JOptionPane.ERROR_MESSAGE);
                return;
            }
            dispose();
        }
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