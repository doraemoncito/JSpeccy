/*
 * JSpeccy.java
 *
 * Created on 21 de enero de 2008, 14:27
 */

package gui;

import java.awt.*;
import java.awt.datatransfer.DataFlavor;
import java.awt.datatransfer.Transferable;
import java.awt.datatransfer.UnsupportedFlavorException;
import java.awt.event.ActionEvent;
import java.awt.event.KeyEvent;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.util.List;
import java.util.MissingResourceException;
import java.util.Objects;
import java.util.ResourceBundle;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.logging.Level;
import java.util.logging.Logger;

import javax.swing.*;
import javax.swing.event.ListSelectionEvent;
import javax.swing.filechooser.FileNameExtensionFilter;
import javax.swing.plaf.basic.BasicFileChooserUI;
import javax.swing.table.TableModel;

import configuration.JSpeccySettings;
import gui.remote.RemoteRestFile;
import gui.remote.RemoteRestFileSystemView;
import gui.remote.RemoteSnapshotChooser;
import gui.remote.RemoteSnapshotLoader;
import jakarta.xml.bind.DataBindingException;
import jakarta.xml.bind.JAXB;
import jakarta.xml.bind.JAXBContext;
import jakarta.xml.bind.JAXBException;
import jakarta.xml.bind.Unmarshaller;
import jspeccy.BundlePropertyResolver;
import jspeccy.JSpeccyCommand;
import lombok.extern.slf4j.Slf4j;
import machine.Interface1DriveListener;
import machine.Keyboard.JoystickModel;
import machine.MachineTypes;
import machine.Spectrum;
import org.springframework.beans.factory.config.ConfigurableListableBeanFactory;
import org.springframework.context.ApplicationContext;
import org.springframework.core.env.Environment;
import org.springframework.stereotype.Component;
import service.EmulatorService;
import service.dto.OperationResult;
import service.dto.SnapshotLoadOptions;
import service.dto.SnapshotLoadResult;
import service.dto.TapeLoadOptions;
import service.dto.TapeLoadResult;
import snapshots.SnapshotException;
import snapshots.SnapshotFactory;
import snapshots.SnapshotFile;
import snapshots.SnapshotSZX;
import snapshots.SnapshotZ80;
import snapshots.SpectrumState;
import utilities.Tape;
import utilities.Tape.TapeState;
import utilities.TapeStateListener;
import zxinfo.ZxinfoService;

import jakarta.inject.Inject;

/**
 * Main Swing window for the ZX Spectrum emulator, including its menus, controls, and snapshot-loading workflows.
 * @author  jsanchez
 */
@Slf4j
@Component
public class JSpeccy extends javax.swing.JFrame {

    /** Bean name under which the runtime-built emulator is registered for the service layer. */
    private static final String SPECTRUM_BEAN_NAME = "spectrum";

    /** Bean name under which the runtime-loaded settings are registered for the service layer. */
    private static final String SETTINGS_BEAN_NAME = "settings";

    /** Recovery outcomes offered after the hibernation snapshot fails to save. */
    private static final int HIBERNATE_RETRY = 0;
    private static final int HIBERNATE_EXIT_WITHOUT_SAVING = 1;
    private static final int HIBERNATE_CANCEL_EXIT = 2;

    @Inject
    private ZxinfoService zxinfoService;

    @Inject
    private EmulatorService emulatorService;

    @Inject
    private ApplicationContext applicationContext;

    private Spectrum spectrum;
    private Tape tape;
    private JSpeccyScreen jscr;
    private File currentFileSnapshot, currentDirSaveSnapshot,
                 currentFileTape, currentDirLoadImage, currentDirSaveImage, currentDirRom;
    private JFileChooser openTapeDlg;
    // Dedicated save chooser for tape creation so an existing filename is offered for replacement
    // instead of being reported as a damaged tape (audit finding 20).
    private JFileChooser createTapeDlg;
    private JFileChooser loadImageDlg, saveImageDlg, IF2RomDlg;
    private RecentFilesMgr recentFilesMgr;
    private ListSelectionModel lsm;
    private TapeCatalogModel tapeCatalogModel;
    private JSpeccySettings settings;
    private SettingsDialog settingsDialog;
    private MicrodriveDialog microdriveDialog;
    private MemoryBrowserDialog memoryBrowserDialog;
    private LoadSaveMemoryDialog loadSaveMemoryDialog;
    private FileNameExtensionFilter allSnapTapeExtension, snapshotExtension, saveSnapshotExtension,
            tapeExtension, createTapeExtension, imageExtension, screenExtension, romExtension;
    private SpectrumState memorySnapshot;
    private JSpeccyCommand clo;

    /** Options &rarr; Theme submenu, built programmatically (see {@link #initThemeMenu()}). */
    private JMenu themeOptionMenu;
    /** Options &rarr; Full screen checkable item, built programmatically (see {@link #initFullScreenMode()}). */
    private JCheckBoxMenuItem fullScreenMenuItem;
    /** Remembers the windowed frame state while full-screen mode is active (headless-testable). */
    private final FullScreenController fullScreenController = new FullScreenController();
    /** The display device used when entering full-screen mode, so the exit is symmetric. */
    private GraphicsDevice fullScreenDevice;

    /** Explicit Save action of the SZX tape-options dialog, added programmatically (see {@link #initSaveSzxTapeDialog()}). */
    private JButton saveSzxCancelButton;
    /**
     * Set only when the SZX tape-options dialog is confirmed with its Save action. Dismissing the
     * dialog (Cancel button, window close button, Escape) leaves it {@code false}, which cancels
     * the snapshot save instead of proceeding with the default "Ignore" choice.
     */
    private boolean saveSzxTapeConfirmed;

    Icon mdrOn = new ImageIcon(getClass().getResource("/icons/microdrive_on.png"));
    Icon mdrOff = new ImageIcon(getClass().getResource("/icons/microdrive_off.png"));
    Icon tapeStopped = new ImageIcon(getClass().getResource("/icons/Akai24x24.png"));
    Icon tapePlaying = new ImageIcon(getClass().getResource("/icons/Akai24x24-playing.png"));
    Icon tapeRecording = new ImageIcon(getClass().getResource("/icons/Akai24x24-recording.png"));

    @Inject
    private Environment environment;

    @Inject
    BundlePropertyResolver bundlePropertyResolver;

    /**
     * Single worker thread that keeps emulator, file and network work off the Swing EDT. Menu,
     * toolbar and drag-and-drop handlers submit their service calls here and apply the results back
     * on the EDT through {@link #dispatcher}. Daemon so it never blocks JVM shutdown.
     */
    private final ExecutorService guiWorker = Executors.newSingleThreadExecutor(runnable -> {
        Thread thread = new Thread(runnable, "gui-worker");
        thread.setDaemon(true);
        return thread;
    });

    /** Runs background work on {@link #guiWorker} and applies results to Swing components on the EDT. */
    private final UiTaskDispatcher dispatcher = new UiTaskDispatcher(guiWorker, SwingUtilities::invokeLater);

    private final TransferHandler handler = new TransferHandler() {
        @Override
        public boolean canImport(TransferHandler.TransferSupport support) {
            if (!support.isDataFlavorSupported(DataFlavor.javaFileListFlavor)) {
                return false;
            }

            // When spectrum is in acceleratedLoading method, anything can be dropped
            if (spectrum.isPaused() && tape.isTapePlaying()) {
                return false;
            }

            boolean copySupported = (COPY & support.getSourceDropActions()) == COPY;

            if (!copySupported) {
                return false;
            }

            support.setDropAction(COPY);

            return true;
        }

        @Override
        public boolean importData(TransferHandler.TransferSupport support) {
            if (!canImport(support)) {
                return false;
            }

            Transferable transfer = support.getTransferable();

            try {
                java.util.List<?> list =
                        (java.util.List<?>) transfer.getTransferData(DataFlavor.javaFileListFlavor);

                if (list.size() != 1) {
                    return false;
                }

                for (Object item : list) {
                    if (!(item instanceof File file)) {
                        return false;
                    }
                    if (file.isDirectory())
                        return false;

                    log.debug("File dropped: {}", file.getAbsolutePath());
                    log.debug("# selected files: {}", list.size());
                    if (snapshotExtension.accept(file)) {
                        recentFilesMgr.addRecentFile(file);
                        if (tape.isTapeRunning()) {
                            tape.stop();
                        }
                        stopEmulation();
                        // The snapshot read is file I/O: run it off the EDT and resume on the EDT
                        // once it finishes, keeping the machine paused until then.
                        File target = file;
                        dispatcher.runAsync(() -> loadSnapshotFile(target),
                                JSpeccy.this::startEmulation);
                        break;
                    }

                    if (tapeExtension.accept(file)) {
                        // when a IF2 ROM is loaded, is needed to extract this rom to allow
                        // autoLoadTape work correctly. The ROM eject is a service call, so it runs
                        // on the worker together with the tape read; the menu state stays on the EDT.
                        final boolean needsRomEject =
                                spectrum.getSpectrumModel().codeModel != MachineTypes.CodeModel.SPECTRUMPLUS3 &&
                                settings.getTapeSettings().isAutoLoadTape() &&
                                extractIF2RomMediaMenu.isEnabled();

                        if (tape.isTapeRunning()) {
                            tape.stop();
                        }

                        // The tape read is file I/O: run it off the EDT. loadTapeFile keeps its
                        // recent-file and error-dialog side effects on the EDT.
                        File target = file;
                        dispatcher.runBackground(() -> {
                            if (needsRomEject) {
                                emulatorService.tapes().ejectRom();
                                runOnEdt(() -> {
                                    insertIF2RomMediaMenu.setEnabled(true);
                                    extractIF2RomMediaMenu.setEnabled(false);
                                });
                            }
                            loadTapeFile(target);
                        });
                        break;
                    }

                    if (romExtension.accept(file)) {
                        if (tape.isTapeRunning()) {
                            tape.stop();
                        }
                        stopEmulation();

                        // The model switch, reset and cartridge read are emulator/file work: run
                        // them off the EDT and resume on the EDT once they finish.
                        File target = file;
                        dispatcher.runAsync(() -> {
                            if (spectrum.getSpectrumModel() != MachineTypes.SPECTRUM48K) {
                                emulatorService.lifecycle().selectModel(MachineTypes.SPECTRUM48K);
                            }

                            emulatorService.lifecycle().requestReset();

                            insertRomFile(target);
                        }, JSpeccy.this::startEmulation);
                        break;
                    }

                    if (screenExtension.accept(file)) {
                        // The screen read is file I/O: run it off the EDT and report failures and
                        // refresh the display on the EDT.
                        File target = file;
                        dispatcher.runAsync(() -> spectrum.loadScreen(target), loaded -> {
                            if (!loaded) {
                                ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
                                JOptionPane.showMessageDialog(getContentPane(), bundle.getString("LOAD_SCREEN_ERROR"),
                                        bundle.getString("LOAD_SCREEN_ERROR_TITLE"), JOptionPane.ERROR_MESSAGE);
                            }
                            spectrum.invalidateScreen(true);
                        });
                        break;
                    }

                    if (file.getName().toLowerCase().endsWith(".bin")) {
                        if (loadSaveMemoryDialog == null) {
                            loadSaveMemoryDialog = new LoadSaveMemoryDialog(spectrum.getMemory());
                        }

                        stopEmulation();
                        loadSaveMemoryDialog.showLoadDialog(getContentPane(), file);
                        startEmulation();
                        break;
                    }
                }
            } catch (UnsupportedFlavorException | IOException e) {
                return false;
            }

            return true;
        }
    };


    public void run(final JSpeccyCommand command) {

        // Load the configuration before building any UI so the persisted GUI theme can drive the
        // look and feel.
        readSettingsFile();
        command.copyArgumentsToSettings(settings);

        // Install the FlatLaf look and feel before any Swing component is constructed.
        installLookAndFeel();

        initComponents();
        initTimeMachineMenu();
        initThemeMenu();
        initFullScreenMode();
        initSaveSzxTapeDialog();
        initKeyboardHelperText();
        polishUi();
        setTransferHandler(handler);
        initEmulator();

        if (command.isIf1().isPresent() && command.getIf1mdv() != null) {
            spectrum.getInterface1().insertFile(0, command.getIf1mdv());
        }

        if (command.getProgramFile() != null) {
            File file = new File(command.getProgramFile());
            if (snapshotExtension.accept(file)) {
                recentFilesMgr.addRecentFile(file);
                MachineTypes previousModel = spectrum.getSpectrumModel();
                SnapshotLoadResult result = loadSnapshotFile(file, command.getModelOverride().orElse(null));
                if (result.success() && previousModel != result.model()) {
                    System.out.printf("JSpeccy switched machine model from %s to %s for %s%n",
                            previousModel, result.model(), file.getName());
                }
            }

            if (tapeExtension.accept(file)) {
                loadTapeFile(file);
            }

            if (romExtension.accept(file)) {
                if (spectrum.getSpectrumModel().codeModel == MachineTypes.CodeModel.SPECTRUMPLUS3) {
                    emulatorService.lifecycle().selectModel(MachineTypes.SPECTRUM48K);
                }

                if (insertRomFile(file)) {
                    emulatorService.lifecycle().requestReset();
                }
            }
        }

        startEmulation();
    }

    /**
     * Installs the FlatLaf look and feel selected by the persisted {@code guiTheme} setting and the
     * OS appearance. Invoked before {@link #initComponents()} so every component is built with the
     * chosen theme. Any failure is logged and the Swing default look and feel is kept.
     */
    private void installLookAndFeel() {
        applyLookAndFeel(ThemeResolver.fromSetting(settings.getEmulatorSettings().getGuiTheme()));
    }

    /**
     * Builds the Options &rarr; Theme submenu (System / Light / Dark) and inserts it into the
     * Options menu right after the Joystick submenu. Kept out of the generated
     * {@link #initComponents()} to avoid touching NetBeans-generated layout code. Selecting a
     * theme persists the setting and re-applies the look and feel immediately.
     */
    private void initThemeMenu() {
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N

        String themeLabel = bundle.getString("JSpeccy.themeOptionMenu.text"); // NOI18N
        themeOptionMenu = new JMenu(themeLabel);
        themeOptionMenu.getAccessibleContext().setAccessibleName(themeLabel);

        ButtonGroup themeButtonGroup = new ButtonGroup();
        JRadioButtonMenuItem systemThemeItem = new JRadioButtonMenuItem(
                bundle.getString("JSpeccy.themeSystem.text")); // NOI18N
        JRadioButtonMenuItem lightThemeItem = new JRadioButtonMenuItem(
                bundle.getString("JSpeccy.themeLight.text")); // NOI18N
        JRadioButtonMenuItem darkThemeItem = new JRadioButtonMenuItem(
                bundle.getString("JSpeccy.themeDark.text")); // NOI18N

        themeButtonGroup.add(systemThemeItem);
        themeButtonGroup.add(lightThemeItem);
        themeButtonGroup.add(darkThemeItem);

        switch (ThemeResolver.fromSetting(settings.getEmulatorSettings().getGuiTheme())) {
            case LIGHT -> lightThemeItem.setSelected(true);
            case DARK -> darkThemeItem.setSelected(true);
            case SYSTEM -> systemThemeItem.setSelected(true);
        }

        systemThemeItem.addActionListener(event -> applyTheme(UiTheme.SYSTEM));
        lightThemeItem.addActionListener(event -> applyTheme(UiTheme.LIGHT));
        darkThemeItem.addActionListener(event -> applyTheme(UiTheme.DARK));

        themeOptionMenu.add(systemThemeItem);
        themeOptionMenu.add(lightThemeItem);
        themeOptionMenu.add(darkThemeItem);

        // Insert right after the Joystick submenu so the display options stay grouped together;
        // fall back to appending when the Joystick submenu is not found.
        int insertIndex = optionsMenu.getMenuComponentCount();
        java.awt.Component[] components = optionsMenu.getMenuComponents();
        for (int index = 0; index < components.length; index++) {
            if (components[index] == joystickOptionMenu) {
                insertIndex = index + 1;
                break;
            }
        }
        optionsMenu.add(themeOptionMenu, insertIndex);
    }

    /** Adds local RZX record/load/save actions without modifying the generated Swing form. */
    private void initTimeMachineMenu() {
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        JMenu timeMachineMenu = new JMenu(bundle.getString("JSpeccy.timeMachineMenu.text")); // NOI18N
        JMenuItem stepBackward = new JMenuItem(bundle.getString("JSpeccy.stepBackTimeMachine.text")); // NOI18N
        JMenuItem stepForward = new JMenuItem(bundle.getString("JSpeccy.stepForwardTimeMachine.text")); // NOI18N
        JMenuItem startRecording = new JMenuItem(bundle.getString("JSpeccy.startTimeMachineRecording.text")); // NOI18N
        JMenuItem saveRecording = new JMenuItem(bundle.getString("JSpeccy.saveTimeMachineRecording.text")); // NOI18N
        JMenuItem loadRecording = new JMenuItem(bundle.getString("JSpeccy.loadTimeMachineRecording.text")); // NOI18N

        stepBackward.setAccelerator(javax.swing.KeyStroke.getKeyStroke(
                java.awt.event.KeyEvent.VK_LEFT, java.awt.event.InputEvent.CTRL_DOWN_MASK));
        stepForward.setAccelerator(javax.swing.KeyStroke.getKeyStroke(
                java.awt.event.KeyEvent.VK_RIGHT, java.awt.event.InputEvent.CTRL_DOWN_MASK));
        stepBackward.addActionListener(event -> navigateTimeMachine(false));
        stepForward.addActionListener(event -> navigateTimeMachine(true));
        startRecording.addActionListener(event -> {
            try {
                spectrum.startRzxRecording();
            } catch (IllegalStateException exception) {
                JOptionPane.showMessageDialog(this, exception.getMessage(),
                        bundle.getString("TIMEMACHINE_RECORDING_ERROR_TITLE"), JOptionPane.ERROR_MESSAGE);
            }
        });
        saveRecording.addActionListener(event -> saveTimeMachineRecording());
        loadRecording.addActionListener(event -> loadTimeMachineRecording());

        timeMachineMenu.add(stepBackward);
        timeMachineMenu.add(stepForward);
        timeMachineMenu.addSeparator();
        timeMachineMenu.add(startRecording);
        timeMachineMenu.add(saveRecording);
        timeMachineMenu.add(loadRecording);
        timeMachineMenu.addMenuListener(new javax.swing.event.MenuListener() {
            @Override
            public void menuSelected(javax.swing.event.MenuEvent event) {
                stepBackward.setEnabled(spectrum.canStepBackwardTimeMachine());
                stepForward.setEnabled(spectrum.canStepForwardTimeMachine());
            }

            @Override
            public void menuDeselected(javax.swing.event.MenuEvent event) {
            }

            @Override
            public void menuCanceled(javax.swing.event.MenuEvent event) {
            }
        });
        mainMenuBar.add(timeMachineMenu, Math.max(0, mainMenuBar.getMenuCount() - 1));
    }

    private void navigateTimeMachine(boolean forward) {
        stopEmulation();
        boolean restored = forward
                ? spectrum.stepForwardTimeMachine() : spectrum.stepBackwardTimeMachine();
        if (restored) {
            jscr.repaint();
        }
    }

    private void saveTimeMachineRecording() {
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        JFileChooser chooser = new JFileChooser(currentDirSaveSnapshot);
        FileNameExtensionFilter rzxFilter = new FileNameExtensionFilter(bundle.getString("RZX_TYPE"), "rzx");
        chooser.setFileFilter(rzxFilter);
        stopEmulation();
        if (chooser.showSaveDialog(getContentPane()) != JFileChooser.APPROVE_OPTION) {
            startEmulation();
            return;
        }

        File target = chooser.getSelectedFile();
        if (!target.getName().toLowerCase(java.util.Locale.ROOT).endsWith(".rzx")) {
            target = new File(target.getAbsolutePath() + ".rzx");
        }
        currentDirSaveSnapshot = chooser.getCurrentDirectory();
        File recordingFile = target;
        dispatcher.runAsync(() -> {
            service.dto.SnapshotSaveResult result = emulatorService.snapshots().save(recordingFile);
            if (!result.success()) {
                showMessageDialogOnEdt(result.error(), bundle.getString("TIMEMACHINE_RECORDING_ERROR_TITLE"),
                        JOptionPane.ERROR_MESSAGE);
            }
        }, this::startEmulation);
    }

    private void loadTimeMachineRecording() {
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        JFileChooser chooser = new JFileChooser(settings.getRecentFilesSettings().getLastSnapshotDir());
        FileNameExtensionFilter rzxFilter = new FileNameExtensionFilter(bundle.getString("RZX_TYPE"), "rzx");
        chooser.setFileFilter(rzxFilter);
        stopEmulation();
        if (chooser.showOpenDialog(getContentPane()) != JFileChooser.APPROVE_OPTION) {
            startEmulation();
            return;
        }

        File target = chooser.getSelectedFile();
        currentFileSnapshot = target;
        settings.getRecentFilesSettings().setLastSnapshotDir(target.getParent());
        recentFilesMgr.addRecentFile(target);
        dispatcher.runAsync(() -> loadSnapshotFile(target), this::startEmulation);
    }

    /**
     * Builds the Options &rarr; Full screen checkable item (with the F11 accelerator) and inserts
     * it into the Options menu right after the Theme submenu. Also registers an Escape binding on
     * the root pane that leaves full-screen mode while it is active. Kept out of the generated
     * {@link #initComponents()} so the generated code and the {@code .form} files stay the single
     * source of truth for component structure.
     */
    private void initFullScreenMode() {
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N

        String fullScreenLabel = bundle.getString("JSpeccy.fullScreenItem.text"); // NOI18N
        fullScreenMenuItem = new JCheckBoxMenuItem(fullScreenLabel);
        fullScreenMenuItem.getAccessibleContext().setAccessibleName(fullScreenLabel);
        fullScreenMenuItem.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_F11, 0));
        fullScreenMenuItem.addActionListener(event -> toggleFullScreen());

        // Insert right after the Theme submenu; fall back to appending when it is not found.
        int insertIndex = optionsMenu.getMenuComponentCount();
        java.awt.Component[] components = optionsMenu.getMenuComponents();
        for (int index = 0; index < components.length; index++) {
            if (components[index] == themeOptionMenu) {
                insertIndex = index + 1;
                break;
            }
        }
        optionsMenu.add(fullScreenMenuItem, insertIndex);

        // Escape leaves full-screen mode while it is active (F11 toggles back in at any time).
        String escapeAction = "exitFullScreen";
        getRootPane().getInputMap(JComponent.WHEN_IN_FOCUSED_WINDOW)
                .put(KeyStroke.getKeyStroke(KeyEvent.VK_ESCAPE, 0), escapeAction);
        getRootPane().getActionMap().put(escapeAction, new AbstractAction() {
            @Override
            public void actionPerformed(ActionEvent event) {
                if (fullScreenController.isFullScreen()) {
                    toggleFullScreen();
                }
            }
        });
    }

    /**
     * Toggles full-screen mode on the EDT: hands the frame to the platform full-screen manager of
     * the display device the frame is currently on, remembering the windowed geometry so exiting
     * restores it exactly. Failures are logged and the windowed state is kept.
     */
    private void toggleFullScreen() {
        runOnEdt(() -> {
            if (fullScreenController.isFullScreen()) {
                FullScreenController.WindowState state = fullScreenController.endFullScreen();
                if (state != null) {
                    exitFullScreen(state);
                }
            } else {
                enterFullScreen();
            }
            fullScreenMenuItem.setSelected(fullScreenController.isFullScreen());
        });
    }

    /**
     * Captures the current frame state and delegates to the platform full-screen manager, which
     * owns the geometry/decoration changes itself. Note that {@link #setUndecorated(boolean)} is
     * deliberately NOT used here: it throws {@code IllegalComponentStateException} for any
     * showing frame, and {@code setVisible(false)} does not destroy the peer. On any failure the
     * frame keeps its windowed geometry, decorations and resizability and the mode is not entered.
     */
    private void enterFullScreen() {
        FullScreenController.WindowState state = captureWindowState();
        GraphicsDevice device = fullScreenDevice();
        try {
            device.setFullScreenWindow(this);
        } catch (RuntimeException ex) {
            log.warn("Could not enter full-screen mode", ex);
            // Leave the platform manager in a clean state; the rollback must never hide the frame
            // (setFullScreenWindow(null) only resets bounds/state it captured itself, a no-op
            // otherwise).
            try {
                device.setFullScreenWindow(null);
            } catch (RuntimeException cleanupFailure) {
                log.warn("Could not reset the full-screen state after a failed entry", cleanupFailure);
            }
            return;
        }
        fullScreenDevice = device;
        fullScreenController.beginFullScreen(state);
    }

    /**
     * Returns the frame to windowed mode through the platform full-screen manager, then re-applies
     * the captured windowed state as a safety net. The decoration flag is deliberately NOT
     * re-applied: the manager owns it and {@link #setUndecorated(boolean)} would throw on the
     * showing frame.
     */
    private void exitFullScreen(FullScreenController.WindowState state) {
        GraphicsDevice device = fullScreenDevice != null ? fullScreenDevice : fullScreenDevice();
        fullScreenDevice = null;
        try {
            device.setFullScreenWindow(null);
        } catch (RuntimeException ex) {
            log.warn("Could not leave full-screen mode", ex);
        }
        try {
            setResizable(state.resizable());
            if (state.bounds() != null) {
                setBounds(state.bounds());
            }
            setExtendedState(state.extendedState());
        } catch (RuntimeException ex) {
            log.warn("Could not restore the windowed state", ex);
        }
    }

    private FullScreenController.WindowState captureWindowState() {
        return new FullScreenController.WindowState(getBounds(), getExtendedState(),
                isUndecorated(), isResizable());
    }

    /**
     * Returns the display device the frame currently sits on (multi-monitor aware), falling back
     * to the default screen when the frame's location is not contained in any device.
     */
    private GraphicsDevice fullScreenDevice() {
        GraphicsEnvironment environment = GraphicsEnvironment.getLocalGraphicsEnvironment();
        Point location = getLocationOnScreen();
        GraphicsDevice device = environment.getDefaultScreenDevice();
        for (GraphicsDevice candidate : environment.getScreenDevices()) {
            if (candidate.getDefaultConfiguration().getBounds().contains(location)) {
                device = candidate;
                break;
            }
        }
        return device;
    }

    /**
     * Applies the post-construction layout polish (toolbar grouping and padding, status-bar
     * padding, dialog margins, accessible names) on top of the NetBeans-generated layout. Kept
     * out of {@link #initComponents()} so the generated code and the {@code .form} files stay the
     * single source of truth for component structure; only purely visual properties change.
     */
    private void polishUi() {
        // Toolbar: group the related actions (file | emulation | display & sound | reset) with
        // separators and keep some breathing room around the buttons.
        openSnapshotButton.setIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.OPEN));
        pauseToggleButton.setIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.PAUSE));
        pauseToggleButton.setSelectedIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.PLAY));
        fastEmulationToggleButton.setIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.FAST_FORWARD));
        doubleSizeToggleButton.setIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.ZOOM_IN));
        doubleSizeToggleButton.setSelectedIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.ZOOM_OUT));
        silenceSoundToggleButton.setIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.SOUND_ON));
        silenceSoundToggleButton.setSelectedIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.SOUND_OFF));
        resetSpectrumButton.setIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.RESET));
        hardResetSpectrumButton.setIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.HARD_RESET));
        tapeBrowserButtonRec.setIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.RECORD));
        tapeBrowserButtonStop.setIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.STOP));
        tapeBrowserButtonRew.setIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.REWIND));
        tapeBrowserButtonPlay.setIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.PLAY));
        tapeBrowserButtonEject.setIcon(new FlatToolbarIcon(FlatToolbarIcon.Symbol.EJECT));
        mainMenuBar.setBorder(BorderFactory.createEmptyBorder(2, UiLayout.SMALL_GAP, 2, UiLayout.SMALL_GAP));
        UiLayout.matchMenuSurfaces(mainMenuBar, toolbarMenu);
        UiLayout.padToolbar(toolbarMenu);
        UiLayout.groupToolbar(toolbarMenu,
                openSnapshotButton, fastEmulationToggleButton, silenceSoundToggleButton);
        UiLayout.applyToolbarAccessibleNames(toolbarMenu);

        // Status bar: uniform padding around the model/microdrive/tape/speed indicators.
        statusPanel.setBorder(null);
        modelLabel.setBorder(null);
        UiLayout.padStatusPanel(statusPanel);
        UiLayout.padLabel(modelLabel);
        UiLayout.flattenSectionBorders(saveSzxChoosePanel);

        // Inline dialogs: consistent content margin, matching the standalone dialog forms.
        // (A JDialog's content pane is always a JPanel, i.e. a JComponent.)
        UiLayout.padDialogContent((JComponent) keyboardHelper.getContentPane());
        UiLayout.padDialogContent((JComponent) tapeBrowserDialog.getContentPane());
        UiLayout.padDialogContent((JComponent) saveSzxTape.getContentPane());
        UiLayout.padDialogContent((JComponent) pokeDialog.getContentPane());

        // State-aware toggle tooltips (audit finding 23): a static "Pause" tooltip is wrong half
        // the time. The model listeners fire on every selection change, whatever the source
        // (toolbar click, menu sync or a programmatic update such as tape playback resuming).
        pauseToggleButton.getModel().addChangeListener(event -> updateToggleTooltips());
        fastEmulationToggleButton.getModel().addChangeListener(event -> updateToggleTooltips());
        doubleSizeToggleButton.getModel().addChangeListener(event -> updateToggleTooltips());
        silenceSoundToggleButton.getModel().addChangeListener(event -> updateToggleTooltips());
        updateToggleTooltips();
    }

    /**
     * Refreshes the toggle-button tooltips (and their accessible names) so they describe the action
     * the button will perform in its current state, e.g. "Pause emulation" vs. "Resume emulation"
     * (audit finding 23). Kept out of {@link #initComponents()} with the rest of the polish.
     */
    private void updateToggleTooltips() {
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        setToggleTooltip(pauseToggleButton, bundle.getString(pauseToggleButton.isSelected()
                ? "JSpeccy.pauseToggleButton.tooltipResume"
                : "JSpeccy.pauseToggleButton.tooltipPause"));
        setToggleTooltip(fastEmulationToggleButton, bundle.getString(fastEmulationToggleButton.isSelected()
                ? "JSpeccy.fastEmulationToggleButton.tooltipOn"
                : "JSpeccy.fastEmulationToggleButton.tooltipOff"));
        setToggleTooltip(doubleSizeToggleButton, bundle.getString(doubleSizeToggleButton.isSelected()
                ? "JSpeccy.doubleSizeToggleButton.tooltipOn"
                : "JSpeccy.doubleSizeToggleButton.tooltipOff"));
        setToggleTooltip(silenceSoundToggleButton, bundle.getString(silenceSoundToggleButton.isSelected()
                ? "JSpeccy.silenceSoundToggleButton.tooltipMute"
                : "JSpeccy.silenceSoundToggleButton.tooltipUnmute"));
    }

    /** Sets both the tooltip and the accessible name so screen readers announce the state too. */
    private static void setToggleTooltip(JToggleButton button, String tooltip) {
        button.setToolTipText(tooltip);
        button.getAccessibleContext().setAccessibleName(tooltip);
    }

    /**
     * Adds an accessible textual summary of the common keyboard mappings below the static keyboard
     * image (audit finding 24): the 48K image alone is not screen-reader friendly. The text is a
     * static quick reference; the image remains the authoritative full layout for every model.
     * Kept out of {@link #initComponents()} like {@link #initSaveSzxTapeDialog()}.
     */
    private void initKeyboardHelperText() {
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        JTextArea helperText = new JTextArea(bundle.getString("JSpeccy.keyboardHelperText.text"));
        helperText.setEditable(false);
        helperText.setLineWrap(true);
        helperText.setWrapStyleWord(true);
        helperText.getAccessibleContext().setAccessibleName(
                bundle.getString("JSpeccy.keyboardHelper.title"));
        JScrollPane helperScroll = new JScrollPane(helperText);
        helperScroll.getAccessibleContext().setAccessibleName(
                bundle.getString("JSpeccy.keyboardHelper.title"));
        helperScroll.setPreferredSize(new Dimension(620, 170));
        keyboardHelper.getContentPane().add(helperScroll, BorderLayout.CENTER);
    }

    /**
     * Turns the SZX tape-options dialog into an explicit Save/Cancel choice: the generated button
     * becomes "Save" (the only way to confirm), a new "Cancel" button is added, and the three tape
     * options get tooltips explaining their consequences. Dismissing the dialog any other way
     * (Cancel button, window close button, Escape) cancels the snapshot save instead of silently
     * proceeding with the default "Ignore" choice. Kept out of {@link #initComponents()} so the
     * generated form remains the single source of truth for the dialog structure.
     */
    private void initSaveSzxTapeDialog() {
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N

        String saveText = bundle.getString("JSpeccy.saveSzxSaveButton.text"); // NOI18N
        saveSzxCloseButton.setText(saveText);
        saveSzxCloseButton.getAccessibleContext().setAccessibleName(saveText);

        String cancelText = bundle.getString("JSpeccy.saveSzxCancelButton.text"); // NOI18N
        saveSzxCancelButton = new JButton(cancelText);
        saveSzxCancelButton.getAccessibleContext().setAccessibleName(cancelText);
        // Cancel only hides the dialog; saveSzxTapeConfirmed stays false, so the caller cancels.
        saveSzxCancelButton.addActionListener(event -> saveSzxTape.setVisible(false));
        // Insert between the Save button and the trailing glue so the actions sit side by side.
        jPanel3.add(saveSzxCancelButton, 2);

        ignoreRadioButton.setToolTipText(bundle.getString("JSpeccy.ignoreRadioButton.tooltip")); // NOI18N
        linkedRadioButton.setToolTipText(bundle.getString("JSpeccy.linkedRadioButton.tooltip")); // NOI18N
        embeddedRadioButton.setToolTipText(bundle.getString("JSpeccy.embeddedRadioButton.tooltip")); // NOI18N
    }

    /**
     * Persists the chosen theme, then re-applies the look and feel across the whole window tree.
     *
     * @param theme the theme selected by the user
     */
    private void applyTheme(UiTheme theme) {
        settings.getEmulatorSettings().setGuiTheme(theme.toSetting());
        persistSettings();
        applyLookAndFeel(theme);
    }

    /**
     * Installs the FlatLaf look and feel for the given theme preference and refreshes every
     * component already on screen so the change is visible immediately.
     *
     * @param theme the user theme preference (System resolves through OS dark-mode detection)
     */
    private void applyLookAndFeel(UiTheme theme) {
        boolean dark = ThemeResolver.resolveIsDark(theme, ThemeResolver.isOsDarkMode());
        String lafClassName = ThemeResolver.lookAndFeelClassName(dark);
        try {
            UIManager.setLookAndFeel(lafClassName);
            for (Window window : Window.getWindows()) {
                SwingUtilities.updateComponentTreeUI(window);
            }
            if (mainMenuBar != null && toolbarMenu != null) {
                UiLayout.matchMenuSurfaces(mainMenuBar, toolbarMenu);
            }
            log.info("Installed the {} look and feel ({} theme)", lafClassName, theme);
        } catch (ReflectiveOperationException | UnsupportedLookAndFeelException ex) {
            log.error("Unable to install the FlatLaf look and feel", ex);
        }
    }

    /**
     * Writes the current in-memory settings to {@code ~/JSpeccy.xml} so changes such as the GUI
     * theme survive a restart. Mirrors the SettingsDialog "Save Settings" persistence.
     */
    private void persistSettings() {
        try (BufferedOutputStream fOut =
                     new BufferedOutputStream(new FileOutputStream(System.getProperty("user.home") + "/JSpeccy.xml"))) {
            JAXB.marshal(settings, fOut);
        } catch (IOException | DataBindingException ex) {
            log.error("Unable to persist the JSpeccy settings file", ex);
        }
    }

    private void verifyConfigFile(boolean deleteFile) {
        File file = new File(System.getProperty("user.home") + "/JSpeccy.xml");
        if (file.exists() && !deleteFile) {
            return;
        }

        if (deleteFile && (!file.delete())) {
            log.error("Unable to delete the corrupted JSpeccy.xml file");
        }

        // Si el archivo de configuración no existe, lo crea de nuevo en el
        // directorio actual copiándolo del bueno que hay siempre en el .jar
        InputStream input = null;
        BufferedOutputStream output = null;
        try {
            input = Spectrum.class.getResourceAsStream("/schema/JSpeccy.xml");
            output = new BufferedOutputStream (new FileOutputStream(System.getProperty("user.home") + "/JSpeccy.xml"));

            byte[] fileConf = new byte[input.available()];
            input.read(fileConf);
            output.write(fileConf, 0, fileConf.length);
        } catch (IOException ioException) {
            log.error("Unable to find configuration file", ioException);
        } finally {
            try {
                if (input != null) {
                    input.close();
                }

                if (output != null) {
                    output.close();
                }
            } catch (IOException ioException) {
                log.error("Unable to close configuration file", ioException);
            }
        }
    }

    private void readSettingsFile() {
        verifyConfigFile(false);

        boolean wasRead = true;
        try {
            // create a JAXBContext capable of handling classes generated into
            // the configuration package
            JAXBContext jc = JAXBContext.newInstance("configuration");

            // create an Unmarshaller
            Unmarshaller unmsh = jc.createUnmarshaller();

            // unmarshal a po instance document into a tree of Java content
            // objects composed of classes from the configuration package.
            settings = (JSpeccySettings) unmsh.unmarshal(new FileInputStream(System.getProperty("user.home") + "/JSpeccy.xml"));
        } catch (JAXBException jexcpt) {
            log.error("Something went very badly during unmarshalling!");
            wasRead = false;
        } catch (FileNotFoundException ioexcpt) {
            log.warn("Can't open the JSpeccy.xml configuration file", ioexcpt);
        }

        if (wasRead)
            return;

        log.info("Trying to create a new JSpeccy.xml file for you");

        verifyConfigFile(true);
        try {
            // create a JAXBContext capable of handling classes generated into
            // the configuration package
            JAXBContext jc = JAXBContext.newInstance("configuration");

            // create an Unmarshaller
            Unmarshaller unmsh = jc.createUnmarshaller();

            // unmarshal a po instance document into a tree of Java content
            // objects composed of classes from the configuration package.
            settings = (JSpeccySettings) unmsh.unmarshal(new FileInputStream(System.getProperty("user.home") + "/JSpeccy.xml"));
        } catch (JAXBException jexcpt) {
            log.error("Something went very very badly with unmarshalling!", jexcpt);
        } catch (FileNotFoundException ioexcpt) {
            log.error("Can't open the JSpeccy.xml configuration file anyway", ioexcpt);
            System.exit(0);
        }

    }

    private void saveRecentFiles() {
        JSpeccySettings toSave = null;
        if (!settings.getEmulatorSettings().isAutosaveConfigOnExit()) {
            try {
                // create a JAXBContext capable of handling classes generated into
                // the configuration package
                JAXBContext jc = JAXBContext.newInstance("configuration");

                // create an Unmarshaller
                Unmarshaller unmsh = jc.createUnmarshaller();

                // unmarshal a po instance document into a tree of Java content
                // objects composed of classes from the configuration package.
                toSave = (JSpeccySettings) unmsh.unmarshal(new FileInputStream(System.getProperty("user.home") + "/JSpeccy.xml"));
            } catch (JAXBException jexcpt) {
                log.error("Something during unmarshalling go very bad!", jexcpt);
            } catch (FileNotFoundException ioexcpt) {
                log.error("Can't open the JSpeccy.xml configuration file", ioexcpt);
            }
        }

        if (toSave == null)
            return;

        toSave.getRecentFilesSettings().getRecentFile().clear();
        for (int idx = 0; idx < recentFilesMgr.size(); idx++) {
            toSave.getRecentFilesSettings().getRecentFile().add(recentFilesMgr.getAbsolutePath(idx));
        }

        if (currentFileSnapshot != null)
            toSave.getRecentFilesSettings().setLastSnapshotDir(currentFileSnapshot.getParent());

        if (currentFileTape != null)
            toSave.getRecentFilesSettings().setLastTapeDir(currentFileTape.getParent());

        if (clo == null) {
            int filterM = 0;
            int zoomM = 0;

            if (palTvFilter.isSelected()) {
                filterM = 1;
            }

            if (rgbFilter.isSelected()) {
                filterM = 2;
            }

            if (bilinearZoom.isSelected()) {
                zoomM = 1;
            }

            if (bicubicZoom.isSelected()) {
                zoomM = 2;
            }

            toSave.getSpectrumSettings().setZoomMethod(zoomM);
            toSave.getSpectrumSettings().setFilterMethod(filterM);
            toSave.getSpectrumSettings().setScanLines(scanlinesFilter.isSelected());
            toSave.getSpectrumSettings().setBorderSize(jscr.getBorderMode());
            toSave.getSpectrumSettings().setZoomed(jscr.isZoomed());
        }

        try {
            BufferedOutputStream fOut =
                new BufferedOutputStream(new FileOutputStream(System.getProperty("user.home") + "/JSpeccy.xml"));
            // create a Marshaller and marshal to conf. file
            JAXB.marshal(toSave, fOut);
            try {
                fOut.close();
            } catch (IOException ex) {
                Logger.getLogger(SettingsDialog.class.getName()).log(Level.SEVERE, null, ex);
            }
        } catch (FileNotFoundException ex) {
            Logger.getLogger(SettingsDialog.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    private void initEmulator() {

        spectrum = new Spectrum(settings);

        // The GUI builds its emulator at runtime instead of declaring it as a bean; register it so
        // the shared service layer can resolve it through its ObjectProvider once operations run.
        registerSpectrumAsBean();

        // The settings were loaded from ~/JSpeccy.xml before the context started; register them the
        // same way so TapeService and friends can resolve them through their ObjectProvider.
        registerSettingsAsBean();

        spectrum.selectHardwareModel(settings.getSpectrumSettings().getDefaultModel());

        spectrum.setJoystick(settings.getKeyboardJoystickSettings().getJoystickModel());

        spectrum.setBorderMode(settings.getSpectrumSettings().getBorderSize());

        spectrum.loadConfigVars();

        tape = new Tape(settings.getTapeSettings());
        spectrum.setTape(tape);
        jscr = new JSpeccyScreen();
        spectrum.setView(jscr);
        jscr.setTvImage(spectrum.getTvImage());
        jscr.setBorderMode(settings.getSpectrumSettings().getBorderSize());
        // Speed reports arrive on the emulation thread; render them on the EDT like the
        // legacy SwingUtilities.invokeLater speed-label writes.
        spectrum.addEmulatorStatusListener(status ->
                SwingUtilities.invokeLater(() -> speedLabel.setText(String.format("%5d%%", status.speedPercent()))));
        // The deck fires its table-model events from whichever thread mutates it (the GUI worker or
        // the emulation thread). Install a wrapper as the catalog's model and forward those events
        // through the EDT so the JTable is only ever updated on the EDT.
        TableModel tapeSourceModel = tape.getTapeTableModel();
        tapeCatalogModel = new TapeCatalogModel(tapeSourceModel);
        tapeCatalog.setModel(tapeCatalogModel);
        tapeSourceModel.addTableModelListener(
                event -> runOnEdt(tapeCatalogModel::fireDataChanged));
        tapeCatalog.getColumnModel().getColumn(0).setMaxWidth(150);
        lsm = tapeCatalog.getSelectionModel();
        lsm.addListSelectionListener((ListSelectionEvent event) -> {
            if (!event.getValueIsAdjusting() && event.getLastIndex() != -1) {
                // Read the selection now (this listener runs on the EDT) and apply the deck change
                // through runOnEdt so the mutation stays on the EDT.
                int block = lsm.getLeadSelectionIndex();
                runOnEdt(() -> tape.setSelectedBlock(block));
            }
        });

        tape.addTapeChangedListener(new TapeChangedListener());
        // Block changes arrive from the emulation thread and the GUI worker; move the selection on
        // the EDT. Setting an already-selected range fires no event, so the resulting
        // setSelectedBlock -> fireTapeBlockChanged -> setSelectionInterval loop terminates.
        tape.addTapeBlockListener(
                (int block) -> runOnEdt(() -> lsm.setSelectionInterval(block, block)));

        spectrum.getInterface1().addInterface1DriveListener(new Interface1DriveListener() {

            @Override
            public void driveSelected(int unit) {
                if (unit == 0) {
                    mdrvLabel.setIcon(mdrOff);
                    mdrvLabel.setToolTipText(
                        ResourceBundle.getBundle("gui/Bundle").getString("MICRODRIVES_STOPPED"));
                } else {
                    mdrvLabel.setIcon(mdrOn);
                    mdrvLabel.setToolTipText(String.format(
                        ResourceBundle.getBundle("gui/Bundle").getString("MICRODRIVE_RUNNING"), unit));
                }
            }

            @Override
            public void driveModified(int drive) {
                // Nothing to do
            }
        });

        // Comfortable, uniform margin around the screen instead of edge-to-edge rendering.
        getContentPane().add(UiLayout.screenMargin(jscr), BorderLayout.CENTER);
        pack();
        addKeyListener(new SwingKeyAdapter(spectrum.getKeyboard()));

        if (settings.getSpectrumSettings().isMutedSound()) {
            silenceMachineMenu.setSelected(true);
            silenceSoundToggleButton.setSelected(true);
        }

        int zoom = settings.getSpectrumSettings().getZoom();
        if (zoom < 2 || zoom > 4) {
            zoom = 2;
            settings.getSpectrumSettings().setZoom(zoom);
        }

        if (settings.getSpectrumSettings().isZoomed()) {
            jscr.setZoom(zoom);
            doubleSizeOption.setSelected(true);
            doubleSizeToggleButton.setSelected(true);
        } else {
            jscr.setZoom(1);
            doubleSizeOption.setSelected(false);
            doubleSizeToggleButton.setSelected(false);
        }

        pack();

        recentFilesMgr = new RecentFilesMgr(settings.getRecentFilesSettings(), recentFilesMenu);

        settingsDialog = new SettingsDialog(settings);

        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        allSnapTapeExtension = new FileNameExtensionFilter(
                bundle.getString("SNAPSHOT_TAPE_TYPE"),
                "sna", "z80", "szx", "sp", "rzx", "tap", "tzx", "csw");
        snapshotExtension = new FileNameExtensionFilter(
                bundle.getString("SNAPSHOT_TYPE"), "sna", "z80", "szx", "sp", "rzx");
        saveSnapshotExtension = new FileNameExtensionFilter(
                bundle.getString("SAVE_SNAPSHOT_TYPE"), "sna", "z80", "szx", "rzx");
        tapeExtension = new FileNameExtensionFilter(
                bundle.getString("TAPE_TYPE"), "tap", "tzx", "csw");
        createTapeExtension = new FileNameExtensionFilter(
                bundle.getString("SAVE_TAPE_TYPE"), "tap", "tzx");
        imageExtension = new FileNameExtensionFilter(
                bundle.getString("IMAGE_TYPE"), "scr", "png");
        screenExtension = new FileNameExtensionFilter(
                bundle.getString("SCR_TYPE"), "scr");
        romExtension  = new FileNameExtensionFilter(
                bundle.getString("ROM_TYPE"), "rom");

        if (settings.getSpectrumSettings().isHibernateMode()) {
            File autoload = new File(System.getProperty("user.home") + "/JSpeccy.szx");
            if (autoload.exists()) {
                SnapshotSZX snapSZX = new SnapshotSZX();
                try {
                    spectrum.setSpectrumState(snapSZX.load(autoload));
                    if (snapSZX.isTapeLinked()) {
                        File tapeLink = new File(snapSZX.getTapeName());

                        if (tapeLink.exists()) {
                            tape.eject();
                            tape.insert(tapeLink);
                            tape.setSelectedBlock(snapSZX.getTapeBlock());
                        } else {
                            // Never ignore a missing linked tape silently: report it and offer to
                            // locate it (modal, like the load-error dialog just below this block).
                            promptMissingLinkedTape(snapSZX.getTapeName());
                        }
                    }
                } catch (SnapshotException ex) {
                    JOptionPane.showMessageDialog(this,
                        ResourceBundle.getBundle("gui/Bundle").getString("HIBERNATE_IMAGE_ERROR"),
                        ResourceBundle.getBundle("gui/Bundle").getString(
                        "HIBERNATE_LOAD_ERROR"), JOptionPane.ERROR_MESSAGE);
                }
            }
        }

        switch (settings.getSpectrumSettings().getZoomMethod()) {
            case 1 -> { // Bilineal
                jscr.setInterpolationMethod(RenderingHints.VALUE_INTERPOLATION_BILINEAR);
                bilinearZoom.setSelected(true);
            }
            case 2 -> { // Bicubic
                jscr.setInterpolationMethod(RenderingHints.VALUE_INTERPOLATION_BICUBIC);
                bicubicZoom.setSelected(true);
            }
            default -> {
                jscr.setInterpolationMethod(RenderingHints.VALUE_INTERPOLATION_NEAREST_NEIGHBOR);
                standardZoom.setSelected(true);
            }
        }

        jscr.setScanlinesFilter(settings.getSpectrumSettings().isScanLines());
        scanlinesFilter.setSelected(settings.getSpectrumSettings().isScanLines());

        switch (settings.getSpectrumSettings().getFilterMethod()) {
            case 1 -> { // PAL TV
                jscr.setPalFilter(true);
                palTvFilter.setSelected(true);
            }
            case 2 -> { // RGB
                jscr.setRgbFilter(true);
                rgbFilter.setSelected(true);
                scanlinesFilter.setEnabled(false);
            }
            default -> {
                jscr.setAnyFilter(settings.getSpectrumSettings().isScanLines());
                noneFilter.setSelected(true);
            }
        }

        updateGuiSelections();

        new Thread(spectrum, "SpectrumThread").start();
    }

    private void exitEmulator() {
        String msg;
        int dialogType;

        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N

        stopEmulation();
        if (spectrum.getInterface1().hasDirtyCartridges()) {
            msg = bundle.getString("DIRTY_CARTRIDGES_WARNING");
            dialogType = JOptionPane.WARNING_MESSAGE;
        } else {
            // Name the consequence instead of a bare "Are you sure?" (audit finding 19).
            msg = bundle.getString("QUIT_CONFIRM");
            dialogType = JOptionPane.QUESTION_MESSAGE;
        }

        if (settings.getEmulatorSettings().isConfirmActions()
                || dialogType == JOptionPane.WARNING_MESSAGE) {
            int ret = JOptionPane.showConfirmDialog(getContentPane(), msg,
                    bundle.getString("QUIT_JSPECCY"),
                    JOptionPane.OK_CANCEL_OPTION, dialogType); // NOI18N

            // Only an explicit OK quits; Cancel, the window close button and Escape all resume.
            if (!ConfirmationResult.fromOptionValue(ret).affirmative()) {
                startEmulation();
                return;
            }
        }

        if (tape.isTapeRunning()) {
            tape.stop();
        }

        if (settings.getSpectrumSettings().isHibernateMode()) {
            SnapshotSZX snapSZX = new SnapshotSZX();
            if (tape.getTapeFilename() != null) {
                snapSZX.setTapeLinked(true);
                snapSZX.setTapeName(tape.getTapeFilename().getAbsolutePath());
                snapSZX.setTapeBlock(tape.getSelectedBlock());
            }

            // A failed hibernation save must not silently discard the current state: offer retry,
            // cancel the exit, or an explicit exit without saving.
            File hibernateFile = new File(System.getProperty("user.home") + "/JSpeccy.szx");
            while (true) {
                try {
                    snapSZX.save(hibernateFile, spectrum.getSpectrumState());
                    break;
                } catch (SnapshotException ex) {
                    log.warn("Could not save the hibernation snapshot to {}", hibernateFile, ex);
                    int recovery = offerHibernateSaveRecovery(hibernateFile);
                    if (recovery == HIBERNATE_CANCEL_EXIT) {
                        startEmulation();
                        return;
                    }
                    if (recovery == HIBERNATE_EXIT_WITHOUT_SAVING) {
                        break;
                    }
                    // HIBERNATE_RETRY: attempt the save again.
                }
            }
        }

        saveRecentFiles(); // debe ser lo último que se hace antes de salir!!!
        dispose();
        System.exit(0);
    }

    /**
     * Offers recovery options after the hibernation snapshot failed to save, so quitting never
     * proceeds silently with the current state unsaved. Runs on the EDT (the exit flow originates
     * from the quit confirmation).
     *
     * @param hibernateFile the snapshot file the save failed on
     * @return {@link #HIBERNATE_RETRY}, {@link #HIBERNATE_EXIT_WITHOUT_SAVING} or
     *         {@link #HIBERNATE_CANCEL_EXIT} (also the outcome of dismissing the dialog)
     */
    private int offerHibernateSaveRecovery(File hibernateFile) {
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle");
        Object[] options = {
                bundle.getString("HIBERNATE_RETRY_OPTION"),
                bundle.getString("HIBERNATE_EXIT_WITHOUT_SAVING_OPTION"),
                bundle.getString("HIBERNATE_CANCEL_OPTION"),
        };
        // Dismissing the dialog (close button, Escape) maps to the third option: stay in JSpeccy.
        int ret = JOptionPane.showOptionDialog(this,
                String.format(bundle.getString("HIBERNATE_SAVE_FAILED_DETAIL"), hibernateFile.getPath()),
                bundle.getString("SNAPSHOT_SAVE_ERROR"), JOptionPane.YES_NO_CANCEL_OPTION,
                JOptionPane.ERROR_MESSAGE, null, options, JOptionPane.CANCEL_OPTION);
        if (ret == 0) {
            return HIBERNATE_RETRY;
        }
        return ret == 1 ? HIBERNATE_EXIT_WITHOUT_SAVING : HIBERNATE_CANCEL_EXIT;
    }

    private void updateGuiSelections() {

        if (spectrum.getSpectrumModel().codeModel != MachineTypes.CodeModel.SPECTRUMPLUS3) {
            if (settings.getInterface1Settings().isConnectedIF1()) {
                IF1MediaMenu.setEnabled(true);
                mdrvLabel.setEnabled(true);
                mdrvLabel.setIcon(mdrOff);
                mdrvLabel.setToolTipText(
                ResourceBundle.getBundle("gui/Bundle").getString("MICRODRIVES_STOPPED"));
            } else {
                IF1MediaMenu.setEnabled(false);
                mdrvLabel.setEnabled(false);
                mdrvLabel.setToolTipText(null);
            }

            IF2MediaMenu.setEnabled(true);
            insertIF2RomMediaMenu.setEnabled(!spectrum.isIF2RomInserted());
            extractIF2RomMediaMenu.setEnabled(spectrum.isIF2RomInserted());
        } else {
            IF1MediaMenu.setEnabled(false);
            IF2MediaMenu.setEnabled(false);
            mdrvLabel.setEnabled(false);
            mdrvLabel.setToolTipText(null);
        }

        switch (spectrum.getSpectrumModel()) {
            case SPECTRUM16K -> spec16kHardware.setSelected(true);
            case SPECTRUM48K -> spec48kHardware.setSelected(true);
            case SPECTRUM128K -> spec128kHardware.setSelected(true);
            case SPECTRUMPLUS2 -> specPlus2Hardware.setSelected(true);
            case SPECTRUMPLUS2A -> {
                specPlus2AHardware.setSelected(true);
                IF2MediaMenu.setEnabled(false);
            }
            case SPECTRUMPLUS3 -> {
                specPlus3Hardware.setSelected(true);
                IF2MediaMenu.setEnabled(false);
            }
        }

        modelLabel.setToolTipText(spectrum.getSpectrumModel().getLongModelName());
        modelLabel.setText(spectrum.getSpectrumModel().getShortModelName());

        switch (spectrum.getJoystick()) {
            case KEMPSTON -> kempstonJoystick.setSelected(true);
            case SINCLAIR1 -> sinclair1Joystick.setSelected(true);
            case SINCLAIR2 -> sinclair2Joystick.setSelected(true);
            case CURSOR -> cursorJoystick.setSelected(true);
            case FULLER -> fullerJoystick.setSelected(true);
            default -> noneJoystick.setSelected(true);
        }

        if (settings.getSpectrumSettings().isULAplus()) {
            if (jscr.isPalFilter()) {
                noneFilter.setSelected(true);
                jscr.setAnyFilter(false);
                scanlinesFilter.setEnabled(true);
                jscr.setScanlinesFilter(scanlinesFilter.isSelected());
                jscr.repaint();
            }
            palTvFilter.setEnabled(false);
        } else {
            palTvFilter.setEnabled(true);
        }

        switch (jscr.getBorderMode()) {
            case 0 -> noBorder.setSelected(true);
            case 2 -> fullBorder.setSelected(true);
            case 3 -> hugeBorder.setSelected(true);
            default -> standardBorder.setSelected(true);
        }
    }

    /**
     * Changes the hardware model after confirming the change: switching models resets the machine
     * and discards the current session, so the consequence is explained and cancellable. Cancelling
     * or dismissing the dialog leaves the machine untouched and restores the menu selection to the
     * model that is still running.
     *
     * @param model the model requested from the Hardware menu
     */
    private void selectHardwareModel(MachineTypes model) {
        if (spectrum.getSpectrumModel() == model) {
            return;
        }

        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle");
        int ret = JOptionPane.showConfirmDialog(getContentPane(),
                bundle.getString("MODEL_CHANGE_WARNING"), bundle.getString("MODEL_CHANGE_TITLE"),
                JOptionPane.YES_NO_OPTION, JOptionPane.WARNING_MESSAGE);
        if (!ConfirmationResult.fromOptionValue(ret).affirmative()) {
            // The clicked menu item is already selected; restore the selection matching the
            // machine that is still running.
            updateGuiSelections();
            return;
        }

        stopEmulation();

        emulatorService.lifecycle().selectModel(model);

        emulatorService.lifecycle().requestReset();

        startEmulation();
    }

    private void startEmulation() {

        if (!pauseToggleButton.isSelected()) {
            // The status/selection widgets are Swing state: keep their updates on the EDT even when
            // this is invoked from the GUI worker (runOnEdt runs inline when already on the EDT).
            runOnEdt(() -> {
                speedLabel.setForeground(UIManager.getColor("Label.foreground"));
                updateGuiSelections();
            });
            emulatorService.lifecycle().start();
        }
    }

    private void stopEmulation() {

        if (!spectrum.isPaused()) {
            emulatorService.lifecycle().pause();
            runOnEdt(() -> {
                speedLabel.setForeground(mutedLabelColor());
                speedLabel.setText("STOP");
                updateGuiSelections();
            });
        }
    }

    /**
     * Returns the theme's muted label color for the paused/STOP state. Hard-coding black/red made
     * the speed indicator unreadable under dark themes and implied a warning where none exists, so
     * the running/stopped distinction now uses the theme's normal vs. disabled label foregrounds.
     */
    private static Color mutedLabelColor() {

        Color muted = UIManager.getColor("Label.disabledForeground");
        return muted != null ? muted : UIManager.getColor("Label.foreground");
    }

    /**
     * Registers the runtime-built emulator as a singleton bean so the shared service layer — which
     * resolves {@code Spectrum} through an {@code ObjectProvider} — can operate on it.
     */
    private void registerSpectrumAsBean() {
        ConfigurableListableBeanFactory beanFactory =
                (ConfigurableListableBeanFactory) applicationContext.getAutowireCapableBeanFactory();
        if (!beanFactory.containsBean(SPECTRUM_BEAN_NAME)) {
            beanFactory.registerSingleton(SPECTRUM_BEAN_NAME, spectrum);
        }
    }

    /**
     * Registers the runtime-loaded settings as a singleton bean so the shared service layer — which
     * resolves {@code JSpeccySettings} through an {@code ObjectProvider} — can operate on them.
     */
    private void registerSettingsAsBean() {
        ConfigurableListableBeanFactory beanFactory =
                (ConfigurableListableBeanFactory) applicationContext.getAutowireCapableBeanFactory();
        if (!beanFactory.containsBean(SETTINGS_BEAN_NAME)) {
            beanFactory.registerSingleton(SETTINGS_BEAN_NAME, settings);
        }
    }

    /**
     * Loads a snapshot file through the shared service layer, reporting failures with the standard
     * snapshot error dialog. Recent-file recording stays with the caller, which records the file
     * before delegating (as the drag-and-drop and command-line paths have always done).
     */
    private void loadSnapshotFile(File file) {
        loadSnapshotFile(file, null);
    }

    private SnapshotLoadResult loadSnapshotFile(File file, MachineTypes modelOverride) {
        SnapshotLoadResult result = emulatorService.snapshots().load(
                file, SnapshotLoadOptions.forGui(), modelOverride);
        if (!result.success()) {
            ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle");
            showMessageDialogOnEdt(localizedSnapshotErrorMessage(bundle, result.error()),
                    bundle.getString("SNAPSHOT_LOAD_ERROR"), JOptionPane.ERROR_MESSAGE);
            return result;
        }
        if (!result.missingLinkedTape().isEmpty()) {
            final String missingTape = result.missingLinkedTape();
            runOnEdt(() -> promptMissingLinkedTape(missingTape));
        }
        return result;
    }

    /**
     * Reports an SZX snapshot whose linked tape file could not be found and offers a file chooser
     * to locate it, so a missing tape is never silently ignored. Must run on the EDT.
     *
     * @param missingTapePath the linked tape path recorded in the snapshot
     */
    private void promptMissingLinkedTape(String missingTapePath) {
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle");
        int ret = JOptionPane.showConfirmDialog(this,
                String.format(bundle.getString("MISSING_LINKED_TAPE"), missingTapePath),
                bundle.getString("MISSING_LINKED_TAPE_TITLE"),
                JOptionPane.YES_NO_OPTION, JOptionPane.WARNING_MESSAGE);
        if (!ConfirmationResult.fromOptionValue(ret).affirmative()) {
            return;
        }

        JFileChooser locateDlg = new JFileChooser(currentFileTape != null
                ? currentFileTape.getParentFile() : null);
        locateDlg.addChoosableFileFilter(tapeExtension);
        locateDlg.setFileFilter(tapeExtension);
        if (locateDlg.showOpenDialog(this) == JFileChooser.APPROVE_OPTION) {
            File located = locateDlg.getSelectedFile();
            tape.eject();
            if (!tape.insert(located)) {
                showMessageDialogOnEdt(String.format(bundle.getString("LOAD_TAPE_ERROR"), located.getPath()),
                        bundle.getString("LOAD_TAPE_ERROR_TITLE"), JOptionPane.ERROR_MESSAGE);
            } else {
                currentFileTape = located;
                settings.getRecentFilesSettings().setLastTapeDir(located.getParent());
            }
        }
    }

    /**
     * Resolves a localized snapshot error message, falling back to the raw text when the service
     * reports a message that is not a {@code gui/Bundle} key (e.g. "File not found: ...").
     */
    private static String localizedSnapshotErrorMessage(ResourceBundle bundle, String messageOrKey) {
        try {
            return bundle.getString(messageOrKey);
        } catch (MissingResourceException e) {
            return messageOrKey;
        }
    }

    /**
     * Runs {@code task} on the EDT, or inline when the caller is already on the EDT. This lets the
     * file-loading helpers below be invoked from the GUI worker thread (drag-and-drop) while keeping
     * their Swing side effects on the EDT.
     */
    private void runOnEdt(Runnable task) {
        if (SwingUtilities.isEventDispatchThread()) {
            task.run();
        } else {
            SwingUtilities.invokeLater(task);
        }
    }

    /** Shows a modal message dialog on the EDT, queuing it when called from a background thread. */
    private void showMessageDialogOnEdt(String message, String title, int messageType) {
        runOnEdt(() -> JOptionPane.showMessageDialog(getContentPane(), message, title, messageType));
    }

    /**
     * Loads a tape file through the shared service layer with the GUI auto-load flavour, recording
     * the file as recent on success and reporting failures with the standard tape error dialog.
     *
     * @return {@code true} when the tape was inserted
     */
    private boolean loadTapeFile(File file) {
        TapeLoadResult result =
                emulatorService.tapes().loadTape(file, null, TapeLoadOptions.forGui());
        if (result.success()) {
            runOnEdt(() -> recentFilesMgr.addRecentFile(file));
            return true;
        }
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        showMessageDialogOnEdt(String.format(bundle.getString("LOAD_TAPE_ERROR"), file.getPath()),
                bundle.getString("LOAD_TAPE_ERROR_TITLE"), JOptionPane.ERROR_MESSAGE);
        return false;
    }

    /**
     * Inserts an IF2 ROM cartridge through the shared service layer, updating the ROM menu state and
     * reporting failures with the standard ROM error dialog.
     *
     * @return {@code true} when the cartridge was inserted
     */
    private boolean insertRomFile(File file) {
        if (emulatorService.tapes().insertRom(file)) {
            runOnEdt(() -> {
                insertIF2RomMediaMenu.setEnabled(false);
                extractIF2RomMediaMenu.setEnabled(true);
            });
            return true;
        }
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        showMessageDialogOnEdt(bundle.getString("LOAD_ROM_ERROR"),
                bundle.getString("LOAD_ROM_ERROR_TITLE"), JOptionPane.ERROR_MESSAGE);
        return false;
    }

    /**
     * Starts tape playback through the shared service layer. When the service resumes emulation (the
     * playback semantics it shares with the MCP tools), the pause toggle is kept in sync.
     */
    private void playTapeMedia() {
        OperationResult result = emulatorService.tapes().playTape();
        if (result.success() && pauseToggleButton.isSelected()) {
            pauseToggleButton.setSelected(false);
            pauseMachineMenu.setSelected(false);
        }
    }

    /**
     * This method is called from within the constructor to initialize the form.
     * WARNING: Do NOT modify this code. The content of this method is
     * always regenerated by the Form Editor.
     */
    // <editor-fold defaultstate="collapsed" desc="Generated Code">//GEN-BEGIN:initComponents
    private void initComponents() {

        keyboardHelper = new javax.swing.JDialog(this);
        keyboardImage = new javax.swing.JLabel();
        closeKeyboardHelper = new javax.swing.JButton();
        joystickButtonGroup = new javax.swing.ButtonGroup();
        hardwareButtonGroup = new javax.swing.ButtonGroup();
        tapeBrowserDialog = new javax.swing.JDialog();
        jScrollPane1 = new javax.swing.JScrollPane();
        tapeCatalog = new javax.swing.JTable();
        jPanel2 = new javax.swing.JPanel();
        tapeBrowserToolbar = new javax.swing.JToolBar();
        tapeBrowserButtonRec = new javax.swing.JButton();
        jSeparator11 = new javax.swing.JToolBar.Separator();
        tapeBrowserButtonStop = new javax.swing.JButton();
        tapeBrowserButtonRew = new javax.swing.JButton();
        tapeBrowserButtonPlay = new javax.swing.JButton();
        jSeparator12 = new javax.swing.JToolBar.Separator();
        tapeBrowserButtonEject = new javax.swing.JButton();
        tapeFilename = new javax.swing.JLabel();
        saveSzxTape = new javax.swing.JDialog();
        jPanel4 = new javax.swing.JPanel();
        tapeMessageInfo = new javax.swing.JLabel();
        tapeFilenameLabel = new javax.swing.JLabel();
        saveSzxChoosePanel = new javax.swing.JPanel();
        ignoreRadioButton = new javax.swing.JRadioButton();
        linkedRadioButton = new javax.swing.JRadioButton();
        embeddedRadioButton = new javax.swing.JRadioButton();
        jPanel3 = new javax.swing.JPanel();
        filler4 = new javax.swing.Box.Filler(new java.awt.Dimension(0, 0), new java.awt.Dimension(0, 0), new java.awt.Dimension(32767, 0));
        saveSzxCloseButton = new javax.swing.JButton();
        filler5 = new javax.swing.Box.Filler(new java.awt.Dimension(25, 25), new java.awt.Dimension(25, 25), new java.awt.Dimension(25, 25));
        saveSzxButtonGroup = new javax.swing.ButtonGroup();
        pokeDialog = new javax.swing.JDialog();
        addrValuePanel = new javax.swing.JPanel();
        pokeAddress = new javax.swing.JLabel();
        addressSpinner = new javax.swing.JSpinner();
        filler1 = new javax.swing.Box.Filler(new java.awt.Dimension(20, 16), new java.awt.Dimension(20, 16), new java.awt.Dimension(20, 16));
        pokeValue = new javax.swing.JLabel();
        valueSpinner = new javax.swing.JSpinner();
        filler2 = new javax.swing.Box.Filler(new java.awt.Dimension(20, 16), new java.awt.Dimension(20, 16), new java.awt.Dimension(20, 16));
        pokeButton = new javax.swing.JButton();
        closePokeDialogPanel = new javax.swing.JPanel();
        closePokeDialogButton = new javax.swing.JButton();
        filtersButtonGroup = new javax.swing.ButtonGroup();
        zoomMethodButtonGroup = new javax.swing.ButtonGroup();
        borderSizeButtonGroup = new javax.swing.ButtonGroup();
        statusPanel = new javax.swing.JPanel();
        modelLabel = new javax.swing.JLabel();
        filler3 = new javax.swing.Box.Filler(new java.awt.Dimension(0, 0), new java.awt.Dimension(0, 0), new java.awt.Dimension(32767, 0));
        mdrvLabel = new javax.swing.JLabel();
        jSeparator10 = new javax.swing.JSeparator();
        tapeLabel = new javax.swing.JLabel();
        jSeparator2 = new javax.swing.JSeparator();
        speedLabel = new javax.swing.JLabel();
        toolbarMenu = new javax.swing.JToolBar();
        openSnapshotButton = new javax.swing.JButton();
        pauseToggleButton = new javax.swing.JToggleButton();
        fastEmulationToggleButton = new javax.swing.JToggleButton();
        doubleSizeToggleButton = new javax.swing.JToggleButton();
        silenceSoundToggleButton = new javax.swing.JToggleButton();
        resetSpectrumButton = new javax.swing.JButton();
        hardResetSpectrumButton = new javax.swing.JButton();
        mainMenuBar = new javax.swing.JMenuBar();
        fileMenu = new javax.swing.JMenu();
        openSnapshot = new javax.swing.JMenuItem();
        openRemoteSnapshotMenuItem = new javax.swing.JMenuItem();
        saveSnapshot = new javax.swing.JMenuItem();
        jSeparator4 = new javax.swing.JPopupMenu.Separator();
        loadMemorySnapshot = new javax.swing.JMenuItem();
        saveMemorySnapshot = new javax.swing.JMenuItem();
        jSeparator15 = new javax.swing.JPopupMenu.Separator();
        loadBinaryFile = new javax.swing.JMenuItem();
        saveBinaryFile = new javax.swing.JMenuItem();
        jSeparator16 = new javax.swing.JPopupMenu.Separator();
        loadScreenShot = new javax.swing.JMenuItem();
        saveScreenShot = new javax.swing.JMenuItem();
        jSeparator1 = new javax.swing.JSeparator();
        recentFilesMenu = new javax.swing.JMenu();
        recentFileMenu0 = new javax.swing.JMenuItem();
        recentFileMenu1 = new javax.swing.JMenuItem();
        recentFileMenu2 = new javax.swing.JMenuItem();
        recentFileMenu3 = new javax.swing.JMenuItem();
        recentFileMenu4 = new javax.swing.JMenuItem();
        jSeparator7 = new javax.swing.JPopupMenu.Separator();
        thisIsTheEndMyFriend = new javax.swing.JMenuItem();
        optionsMenu = new javax.swing.JMenu();
        doubleSizeOption = new javax.swing.JCheckBoxMenuItem();
        zoomMethodOptionMenu = new javax.swing.JMenu();
        standardZoom = new javax.swing.JRadioButtonMenuItem();
        bilinearZoom = new javax.swing.JRadioButtonMenuItem();
        bicubicZoom = new javax.swing.JRadioButtonMenuItem();
        borderSizeOptionMenu = new javax.swing.JMenu();
        noBorder = new javax.swing.JRadioButtonMenuItem();
        standardBorder = new javax.swing.JRadioButtonMenuItem();
        fullBorder = new javax.swing.JRadioButtonMenuItem();
        hugeBorder = new javax.swing.JRadioButtonMenuItem();
        filtersOptionMenu = new javax.swing.JMenu();
        noneFilter = new javax.swing.JRadioButtonMenuItem();
        palTvFilter = new javax.swing.JRadioButtonMenuItem();
        rgbFilter = new javax.swing.JRadioButtonMenuItem();
        jSeparator20 = new javax.swing.JPopupMenu.Separator();
        scanlinesFilter = new javax.swing.JCheckBoxMenuItem();
        jSeparator19 = new javax.swing.JPopupMenu.Separator();
        joystickOptionMenu = new javax.swing.JMenu();
        noneJoystick = new javax.swing.JRadioButtonMenuItem();
        kempstonJoystick = new javax.swing.JRadioButtonMenuItem();
        sinclair1Joystick = new javax.swing.JRadioButtonMenuItem();
        sinclair2Joystick = new javax.swing.JRadioButtonMenuItem();
        cursorJoystick = new javax.swing.JRadioButtonMenuItem();
        fullerJoystick = new javax.swing.JRadioButtonMenuItem();
        jSeparator18 = new javax.swing.JPopupMenu.Separator();
        settingsOptionsMenu = new javax.swing.JMenuItem();
        machineMenu = new javax.swing.JMenu();
        pauseMachineMenu = new javax.swing.JCheckBoxMenuItem();
        silenceMachineMenu = new javax.swing.JCheckBoxMenuItem();
        jSeparator17 = new javax.swing.JPopupMenu.Separator();
        resetMachineMenu = new javax.swing.JMenuItem();
        hardResetMachineMenu = new javax.swing.JMenuItem();
        nmiMachineMenu = new javax.swing.JMenuItem();
        jSeparator3 = new javax.swing.JPopupMenu.Separator();
        pokeMachineMenu = new javax.swing.JMenuItem();
        memoryBrowserMachineMenu = new javax.swing.JMenuItem();
        jSeparator14 = new javax.swing.JPopupMenu.Separator();
        hardwareMachineMenu = new javax.swing.JMenu();
        spec16kHardware = new javax.swing.JRadioButtonMenuItem();
        spec48kHardware = new javax.swing.JRadioButtonMenuItem();
        spec128kHardware = new javax.swing.JRadioButtonMenuItem();
        specPlus2Hardware = new javax.swing.JRadioButtonMenuItem();
        specPlus2AHardware = new javax.swing.JRadioButtonMenuItem();
        specPlus3Hardware = new javax.swing.JRadioButtonMenuItem();
        mediaMenu = new javax.swing.JMenu();
        tapeMediaMenu = new javax.swing.JMenu();
        openTapeMediaMenu = new javax.swing.JMenuItem();
        playTapeMediaMenu = new javax.swing.JMenuItem();
        browserTapeMediaMenu = new javax.swing.JMenuItem();
        rewindTapeMediaMenu = new javax.swing.JMenuItem();
        ejectTapeMediaMenu = new javax.swing.JMenuItem();
        jSeparator5 = new javax.swing.JPopupMenu.Separator();
        createTapeMediaMenu = new javax.swing.JMenuItem();
        clearTapeMediaMenu = new javax.swing.JMenuItem();
        jSeparator6 = new javax.swing.JPopupMenu.Separator();
        recordStartTapeMediaMenu = new javax.swing.JMenuItem();
        recordStopTapeMediaMenu = new javax.swing.JMenuItem();
        jSeparator13 = new javax.swing.JPopupMenu.Separator();
        reloadTapeMediaMenu = new javax.swing.JMenuItem();
        jSeparator8 = new javax.swing.JPopupMenu.Separator();
        IF1MediaMenu = new javax.swing.JMenu();
        microdrivesIF1MediaMenu = new javax.swing.JMenuItem();
        jSeparator9 = new javax.swing.JPopupMenu.Separator();
        IF2MediaMenu = new javax.swing.JMenu();
        insertIF2RomMediaMenu = new javax.swing.JMenuItem();
        extractIF2RomMediaMenu = new javax.swing.JMenuItem();
        helpMenu = new javax.swing.JMenu();
        imageHelpMenu = new javax.swing.JMenuItem();
        aboutHelpMenu = new javax.swing.JMenuItem();

        java.util.ResourceBundle bundle = java.util.ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        keyboardHelper.setTitle(bundle.getString("JSpeccy.keyboardHelper.title")); // NOI18N

        keyboardImage.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/Keyboard48k.png"))); // NOI18N
        keyboardImage.setText(bundle.getString("JSpeccy.keyboardImage.text")); // NOI18N
        keyboardHelper.getContentPane().add(keyboardImage, java.awt.BorderLayout.PAGE_START);

        closeKeyboardHelper.setText(bundle.getString("JSpeccy.closeKeyboardHelper.text")); // NOI18N
        closeKeyboardHelper.addActionListener(this::closeKeyboardHelperActionPerformed);
        keyboardHelper.getContentPane().add(closeKeyboardHelper, java.awt.BorderLayout.PAGE_END);

        tapeBrowserDialog.setTitle(bundle.getString("JSpeccy.tapeBrowserDialog.title")); // NOI18N

        tapeCatalog.setModel(new javax.swing.table.DefaultTableModel(
            new Object [][] {
                {null, null, null}
            },
            new String [] {
                "Block Number", "Block Type", "Block information"
            }
        ) {
            boolean[] canEdit = new boolean [] {
                false, false, false
            };

            public boolean isCellEditable(int rowIndex, int columnIndex) {
                return canEdit [columnIndex];
            }
        });
        tapeCatalog.setAutoResizeMode(javax.swing.JTable.AUTO_RESIZE_LAST_COLUMN);
        tapeCatalog.setSelectionMode(javax.swing.ListSelectionModel.SINGLE_SELECTION);
        tapeCatalog.getTableHeader().setReorderingAllowed(false);
        jScrollPane1.setViewportView(tapeCatalog);
        tapeCatalog.getColumnModel().getSelectionModel().setSelectionMode(javax.swing.ListSelectionModel.SINGLE_SELECTION);
        if (tapeCatalog.getColumnModel().getColumnCount() > 0) {
            tapeCatalog.getColumnModel().getColumn(0).setResizable(false);
            tapeCatalog.getColumnModel().getColumn(0).setHeaderValue(bundle.getString("JSpeccy.tapeCatalog.columnModel.title0")); // NOI18N
            tapeCatalog.getColumnModel().getColumn(1).setHeaderValue(bundle.getString("JSpeccy.tapeCatalog.columnModel.title1")); // NOI18N
            tapeCatalog.getColumnModel().getColumn(2).setHeaderValue(bundle.getString("JSpeccy.tapeCatalog.columnModel.title2")); // NOI18N
        }

        tapeBrowserDialog.getContentPane().add(jScrollPane1, java.awt.BorderLayout.CENTER);

        tapeBrowserToolbar.setRollover(true);

        tapeBrowserButtonRec.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/32x32/player-rec.png"))); // NOI18N
        tapeBrowserButtonRec.setText(bundle.getString("JSpeccy.tapeBrowserButtonRec.text")); // NOI18N
        tapeBrowserButtonRec.setToolTipText(bundle.getString("JSpeccy.tapeBrowserButtonRec.tooltip.text")); // NOI18N
        tapeBrowserButtonRec.setEnabled(false);
        tapeBrowserButtonRec.setHorizontalTextPosition(javax.swing.SwingConstants.CENTER);
        tapeBrowserButtonRec.setVerticalTextPosition(javax.swing.SwingConstants.BOTTOM);
        tapeBrowserButtonRec.addActionListener(this::recordStartTapeMediaMenuActionPerformed);
        tapeBrowserToolbar.add(tapeBrowserButtonRec);

        jSeparator11.setSeparatorSize(new java.awt.Dimension(25, 10));
        tapeBrowserToolbar.add(jSeparator11);

        tapeBrowserButtonStop.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/32x32/player_stop.png"))); // NOI18N
        tapeBrowserButtonStop.setText(bundle.getString("JSpeccy.tapeBrowserButtonStop.text")); // NOI18N
        tapeBrowserButtonStop.setToolTipText(bundle.getString("JSpeccy.tapeBrowserButtonStop.tooltip.text")); // NOI18N
        tapeBrowserButtonStop.setEnabled(false);
        tapeBrowserButtonStop.setHorizontalTextPosition(javax.swing.SwingConstants.CENTER);
        tapeBrowserButtonStop.setVerticalTextPosition(javax.swing.SwingConstants.BOTTOM);
        tapeBrowserButtonStop.addActionListener(this::tapeBrowserButtonStopActionPerformed);
        tapeBrowserToolbar.add(tapeBrowserButtonStop);

        tapeBrowserButtonRew.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/32x32/player_rew.png"))); // NOI18N
        tapeBrowserButtonRew.setText(bundle.getString("JSpeccy.tapeBrowserButtonRew.text")); // NOI18N
        tapeBrowserButtonRew.setToolTipText(bundle.getString("JSpeccy.tapeBrowserButtonRew.tooltip.text")); // NOI18N
        tapeBrowserButtonRew.setEnabled(false);
        tapeBrowserButtonRew.setHorizontalTextPosition(javax.swing.SwingConstants.CENTER);
        tapeBrowserButtonRew.setVerticalTextPosition(javax.swing.SwingConstants.BOTTOM);
        tapeBrowserButtonRew.addActionListener(this::rewindTapeMediaMenuActionPerformed);
        tapeBrowserToolbar.add(tapeBrowserButtonRew);

        tapeBrowserButtonPlay.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/32x32/player_play.png"))); // NOI18N
        tapeBrowserButtonPlay.setText(bundle.getString("JSpeccy.tapeBrowserButtonPlay.text")); // NOI18N
        tapeBrowserButtonPlay.setToolTipText(bundle.getString("JSpeccy.tapeBrowserButtonPlay.tooltip.text")); // NOI18N
        tapeBrowserButtonPlay.setEnabled(false);
        tapeBrowserButtonPlay.setHorizontalTextPosition(javax.swing.SwingConstants.CENTER);
        tapeBrowserButtonPlay.setVerticalTextPosition(javax.swing.SwingConstants.BOTTOM);
        tapeBrowserButtonPlay.addActionListener(this::tapeBrowserButtonPlayActionPerformed);
        tapeBrowserToolbar.add(tapeBrowserButtonPlay);

        jSeparator12.setSeparatorSize(new java.awt.Dimension(25, 10));
        tapeBrowserToolbar.add(jSeparator12);

        tapeBrowserButtonEject.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/32x32/player_eject.png"))); // NOI18N
        tapeBrowserButtonEject.setText(bundle.getString("JSpeccy.tapeBrowserButtonEject.text")); // NOI18N
        tapeBrowserButtonEject.setToolTipText(bundle.getString("JSpeccy.tapeBrowserButtonEject.tooltip.text")); // NOI18N
        tapeBrowserButtonEject.setEnabled(false);
        tapeBrowserButtonEject.setHorizontalTextPosition(javax.swing.SwingConstants.CENTER);
        tapeBrowserButtonEject.setVerticalTextPosition(javax.swing.SwingConstants.BOTTOM);
        tapeBrowserButtonEject.addActionListener(this::tapeBrowserButtonEjectActionPerformed);
        tapeBrowserToolbar.add(tapeBrowserButtonEject);

        jPanel2.add(tapeBrowserToolbar);

        tapeBrowserDialog.getContentPane().add(jPanel2, java.awt.BorderLayout.PAGE_END);

        tapeFilename.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        tapeFilename.setText(bundle.getString("JSpeccy.tapeFilename.text")); // NOI18N
        tapeBrowserDialog.getContentPane().add(tapeFilename, java.awt.BorderLayout.PAGE_START);

        saveSzxTape.setTitle(bundle.getString("JSpeccy.saveSzxTapeDialog.title.text")); // NOI18N
        saveSzxTape.setModal(true);

        jPanel4.setLayout(new java.awt.GridLayout(3, 0, 5, 5));

        tapeMessageInfo.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        tapeMessageInfo.setText(bundle.getString("JSpeccy.tapeMessageInfo.text")); // NOI18N
        jPanel4.add(tapeMessageInfo);

        // Ordinary status text: keep the theme's label color instead of a hard-coded red that
        // reads as a warning and disappears under dark themes (audit finding 14).
        tapeFilenameLabel.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
        jPanel4.add(tapeFilenameLabel);

        saveSzxChoosePanel.setBorder(javax.swing.BorderFactory.createTitledBorder(bundle.getString("JSpeccy.saveSzxChoosePanel.title"))); // NOI18N

        saveSzxButtonGroup.add(ignoreRadioButton);
        ignoreRadioButton.setSelected(true);
        ignoreRadioButton.setText(bundle.getString("JSpeccy.ignoreRadioButton.text")); // NOI18N
        saveSzxChoosePanel.add(ignoreRadioButton);

        saveSzxButtonGroup.add(linkedRadioButton);
        linkedRadioButton.setText(bundle.getString("JSpeccy.linkedRadioButton.text")); // NOI18N
        saveSzxChoosePanel.add(linkedRadioButton);

        saveSzxButtonGroup.add(embeddedRadioButton);
        embeddedRadioButton.setText(bundle.getString("JSpeccy.embeddedRadioButton.text")); // NOI18N
        saveSzxChoosePanel.add(embeddedRadioButton);

        jPanel4.add(saveSzxChoosePanel);

        saveSzxTape.getContentPane().add(jPanel4, java.awt.BorderLayout.CENTER);

        jPanel3.setLayout(new javax.swing.BoxLayout(jPanel3, javax.swing.BoxLayout.LINE_AXIS));
        jPanel3.add(filler4);

        saveSzxCloseButton.setText(bundle.getString("JSpeccy.saveSzxCloseButton.text")); // NOI18N
        saveSzxCloseButton.addActionListener(this::saveSzxCloseButtonActionPerformed);
        jPanel3.add(saveSzxCloseButton);
        jPanel3.add(filler5);

        saveSzxTape.getContentPane().add(jPanel3, java.awt.BorderLayout.PAGE_END);

        pokeDialog.setTitle(bundle.getString("JSpecy.pokeDialog.title.text")); // NOI18N
        pokeDialog.getContentPane().setLayout(new javax.swing.BoxLayout(pokeDialog.getContentPane(), javax.swing.BoxLayout.PAGE_AXIS));

        pokeAddress.setText(bundle.getString("JSpeccy.pokeAddress.text")); // NOI18N
        addrValuePanel.add(pokeAddress);

        addressSpinner.setModel(new javax.swing.SpinnerNumberModel(23296, 16384, 65535, 1));
        addressSpinner.addChangeListener(this::addressSpinnerStateChanged);
        addrValuePanel.add(addressSpinner);
        addrValuePanel.add(filler1);

        pokeValue.setText(bundle.getString("JSpeccy.pokeValue.text")); // NOI18N
        addrValuePanel.add(pokeValue);

        valueSpinner.setModel(new javax.swing.SpinnerNumberModel(0, 0, 255, 1));
        valueSpinner.addChangeListener(this::valueSpinnerStateChanged);
        addrValuePanel.add(valueSpinner);
        addrValuePanel.add(filler2);

        pokeButton.setText(bundle.getString("JSpeccy.pokeButton.text")); // NOI18N
        pokeButton.setEnabled(false);
        pokeButton.addActionListener(this::pokeButtonActionPerformed);
        addrValuePanel.add(pokeButton);

        pokeDialog.getContentPane().add(addrValuePanel);

        closePokeDialogButton.setText(bundle.getString("JSpeccy.closePokeDialogButton.text")); // NOI18N
        closePokeDialogButton.addActionListener(this::closePokeDialogButtonActionPerformed);
        closePokeDialogPanel.add(closePokeDialogButton);

        pokeDialog.getContentPane().add(closePokeDialogPanel);

        setDefaultCloseOperation(javax.swing.WindowConstants.DO_NOTHING_ON_CLOSE);
        setTitle(bundle.getString("JSpeccy.title")); // NOI18N
        setIconImage(Toolkit.getDefaultToolkit().getImage(
            JSpeccy.class.getResource("/icons/JSpeccy48x48.png")));
    // Audit finding 25: the frame is resizable; the screen keeps its fixed size centered in the
    // margin wrapper and the toolbar/status bars stretch, so nothing clips at any size.
    setResizable(true);
    addWindowListener(new java.awt.event.WindowAdapter() {
        public void windowClosing(java.awt.event.WindowEvent evt) {
            formWindowClosing(evt);
        }
    });

    statusPanel.setBorder(javax.swing.BorderFactory.createEtchedBorder());
    statusPanel.setLayout(new javax.swing.BoxLayout(statusPanel, javax.swing.BoxLayout.LINE_AXIS));

    modelLabel.setText(bundle.getString("JSpeccy.modelLabel.text")); // NOI18N
    modelLabel.setToolTipText(bundle.getString("JSpeccy.modelLabel.toolTipText")); // NOI18N
    modelLabel.setBorder(new javax.swing.border.SoftBevelBorder(javax.swing.border.BevelBorder.RAISED));
    statusPanel.add(modelLabel);
    statusPanel.add(filler3);

    mdrvLabel.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
    mdrvLabel.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/microdrive_on.png"))); // NOI18N
    mdrvLabel.setText(bundle.getString("JSpeccy.mdrvLabel.text")); // NOI18N
    mdrvLabel.setEnabled(false);
    mdrvLabel.setMaximumSize(new java.awt.Dimension(26, 26));
    mdrvLabel.setMinimumSize(new java.awt.Dimension(26, 26));
    mdrvLabel.setPreferredSize(new java.awt.Dimension(26, 26));
    mdrvLabel.addMouseListener(new java.awt.event.MouseAdapter() {
        public void mouseClicked(java.awt.event.MouseEvent evt) {
            mdrvLabelMouseClicked(evt);
        }
    });
    statusPanel.add(mdrvLabel);

    jSeparator10.setOrientation(javax.swing.SwingConstants.VERTICAL);
    jSeparator10.setMaximumSize(new java.awt.Dimension(5, 32767));
    jSeparator10.setMinimumSize(new java.awt.Dimension(3, 16));
    jSeparator10.setPreferredSize(new java.awt.Dimension(3, 16));
    jSeparator10.setRequestFocusEnabled(false);
    statusPanel.add(jSeparator10);

    tapeLabel.setHorizontalAlignment(javax.swing.SwingConstants.CENTER);
    tapeLabel.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/Akai24x24.png"))); // NOI18N
    tapeLabel.setBorder(javax.swing.BorderFactory.createEmptyBorder(1, 1, 1, 1));
    tapeLabel.setEnabled(false);
    tapeLabel.setHorizontalTextPosition(javax.swing.SwingConstants.CENTER);
    tapeLabel.setPreferredSize(new java.awt.Dimension(30, 26));
    tapeLabel.setRequestFocusEnabled(false);
    tapeLabel.addMouseListener(new java.awt.event.MouseAdapter() {
        public void mouseClicked(java.awt.event.MouseEvent evt) {
            tapeLabelMouseClicked(evt);
        }
    });
    statusPanel.add(tapeLabel);

    jSeparator2.setOrientation(javax.swing.SwingConstants.VERTICAL);
    jSeparator2.setMaximumSize(new java.awt.Dimension(5, 32767));
    jSeparator2.setMinimumSize(new java.awt.Dimension(3, 16));
    jSeparator2.setPreferredSize(new java.awt.Dimension(3, 16));
    jSeparator2.setRequestFocusEnabled(false);
    statusPanel.add(jSeparator2);

    speedLabel.setHorizontalAlignment(javax.swing.SwingConstants.RIGHT);
    speedLabel.setText(bundle.getString("JSpeccy.speedLabel.text")); // NOI18N
    speedLabel.setBorder(javax.swing.BorderFactory.createEmptyBorder(1, 1, 1, 1));
    speedLabel.setMaximumSize(new java.awt.Dimension(85, 18));
    speedLabel.setMinimumSize(new java.awt.Dimension(50, 18));
    speedLabel.setPreferredSize(new java.awt.Dimension(60, 18));
    speedLabel.setRequestFocusEnabled(false);
    statusPanel.add(speedLabel);

    getContentPane().add(statusPanel, java.awt.BorderLayout.PAGE_END);

    toolbarMenu.setRollover(true);

    openSnapshotButton.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/fileopen.png"))); // NOI18N
    openSnapshotButton.setToolTipText(bundle.getString("JSpeccy.openSnapshotButton.toolTipText")); // NOI18N
    openSnapshotButton.setHorizontalTextPosition(javax.swing.SwingConstants.CENTER);
    openSnapshotButton.setVerticalTextPosition(javax.swing.SwingConstants.BOTTOM);
    openSnapshotButton.addActionListener(this::openSnapshotActionPerformed);
    toolbarMenu.add(openSnapshotButton);

    pauseToggleButton.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/player_pause.png"))); // NOI18N
    pauseToggleButton.setToolTipText(bundle.getString("JSpeccy.pauseToggleButton.toolTipText")); // NOI18N
    pauseToggleButton.setHorizontalTextPosition(javax.swing.SwingConstants.CENTER);
    pauseToggleButton.setSelectedIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/player_play.png"))); // NOI18N
    pauseToggleButton.setVerticalTextPosition(javax.swing.SwingConstants.BOTTOM);
    pauseToggleButton.addActionListener(this::pauseMachineMenuActionPerformed);
    toolbarMenu.add(pauseToggleButton);

    fastEmulationToggleButton.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/player_fwd.png"))); // NOI18N
    fastEmulationToggleButton.setText(bundle.getString("JSpeccy.fastEmulationToggleButton.text")); // NOI18N
    fastEmulationToggleButton.setToolTipText(bundle.getString("JSpeccy.fastEmulationToggleButton.toolTipText")); // NOI18N
    fastEmulationToggleButton.setHorizontalTextPosition(javax.swing.SwingConstants.CENTER);
    fastEmulationToggleButton.setVerticalTextPosition(javax.swing.SwingConstants.BOTTOM);
    fastEmulationToggleButton.addActionListener(this::fastEmulationToggleButtonActionPerformed);
    toolbarMenu.add(fastEmulationToggleButton);

    doubleSizeToggleButton.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/viewmag+.png"))); // NOI18N
    doubleSizeToggleButton.setToolTipText(bundle.getString("JSpeccy.doubleSizeToggleButton.toolTipText")); // NOI18N
    doubleSizeToggleButton.setHorizontalTextPosition(javax.swing.SwingConstants.CENTER);
    doubleSizeToggleButton.setSelectedIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/viewmag-.png"))); // NOI18N
    doubleSizeToggleButton.setVerticalTextPosition(javax.swing.SwingConstants.BOTTOM);
    doubleSizeToggleButton.addActionListener(this::doubleSizeOptionActionPerformed);
    toolbarMenu.add(doubleSizeToggleButton);

    silenceSoundToggleButton.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/sound-on-16x16.png"))); // NOI18N
    silenceSoundToggleButton.setToolTipText(bundle.getString("JSpeccy.silenceSoundToggleButton.toolTipText")); // NOI18N
    silenceSoundToggleButton.setHorizontalTextPosition(javax.swing.SwingConstants.CENTER);
    silenceSoundToggleButton.setSelectedIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/sound-off-16x16.png"))); // NOI18N
    silenceSoundToggleButton.setVerticalTextPosition(javax.swing.SwingConstants.BOTTOM);
    silenceSoundToggleButton.addActionListener(this::silenceSoundToggleButtonActionPerformed);
    toolbarMenu.add(silenceSoundToggleButton);

    resetSpectrumButton.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/shutdown.png"))); // NOI18N
    resetSpectrumButton.setToolTipText(bundle.getString("JSpeccy.resetSpectrumButton.toolTipText")); // NOI18N
    resetSpectrumButton.setHorizontalTextPosition(javax.swing.SwingConstants.CENTER);
    resetSpectrumButton.setVerticalTextPosition(javax.swing.SwingConstants.BOTTOM);
    resetSpectrumButton.addActionListener(this::resetMachineMenuActionPerformed);
    toolbarMenu.add(resetSpectrumButton);

    hardResetSpectrumButton.setIcon(new javax.swing.ImageIcon(getClass().getResource("/icons/exit.png"))); // NOI18N
    hardResetSpectrumButton.setToolTipText(bundle.getString("JSpeccy.hardResetSpectrumButton.toolTipText")); // NOI18N
    hardResetSpectrumButton.setHorizontalTextPosition(javax.swing.SwingConstants.CENTER);
    hardResetSpectrumButton.setVerticalTextPosition(javax.swing.SwingConstants.BOTTOM);
    hardResetSpectrumButton.addActionListener(this::hardResetSpectrumButtonActionPerformed);
    toolbarMenu.add(hardResetSpectrumButton);

    getContentPane().add(toolbarMenu, java.awt.BorderLayout.PAGE_START);

    fileMenu.setText(bundle.getString("JSpeccy.fileMenu.text")); // NOI18N

    openSnapshot.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_F3, 0));
    openSnapshot.setText(bundle.getString("JSpeccy.openSnapshot.text")); // NOI18N
    openSnapshot.addActionListener(this::openSnapshotActionPerformed);
    fileMenu.add(openSnapshot);

    openRemoteSnapshotMenuItem.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_F3, java.awt.event.InputEvent.ALT_DOWN_MASK));
    openRemoteSnapshotMenuItem.setText(bundle.getString("JSpeccy.openRemoteSnapshot.text")); // NOI18N
    openRemoteSnapshotMenuItem.addActionListener(this::openRemoteSnapshotActionPerformed);
    fileMenu.add(openRemoteSnapshotMenuItem);

    saveSnapshot.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_F2, 0));
    saveSnapshot.setText(bundle.getString("JSpeccy.saveSnapshot.text")); // NOI18N
    saveSnapshot.addActionListener(this::saveSnapshotActionPerformed);
    fileMenu.add(saveSnapshot);
    fileMenu.add(jSeparator4);

    loadMemorySnapshot.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_L, java.awt.event.InputEvent.ALT_DOWN_MASK));
    loadMemorySnapshot.setText(bundle.getString("JSpeccy.loadMemorySnapshot.text")); // NOI18N
    loadMemorySnapshot.setEnabled(false);
    loadMemorySnapshot.addActionListener(this::loadMemorySnapshotActionPerformed);
    fileMenu.add(loadMemorySnapshot);

    saveMemorySnapshot.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_S, java.awt.event.InputEvent.ALT_DOWN_MASK));
    saveMemorySnapshot.setText(bundle.getString("JSpeccy.saveMemorySnapshot.text")); // NOI18N
    saveMemorySnapshot.addActionListener(this::saveMemorySnapshotActionPerformed);
    fileMenu.add(saveMemorySnapshot);
    fileMenu.add(jSeparator15);

    loadBinaryFile.setText(bundle.getString("JSpeccy.loadBinaryFile.text")); // NOI18N
    loadBinaryFile.addActionListener(this::loadBinaryFileActionPerformed);
    fileMenu.add(loadBinaryFile);

    saveBinaryFile.setText(bundle.getString("JSpeccy.saveBinaryFile.text")); // NOI18N
    saveBinaryFile.addActionListener(this::saveBinaryFileActionPerformed);
    fileMenu.add(saveBinaryFile);
    fileMenu.add(jSeparator16);

    loadScreenShot.setText(bundle.getString("JSpeccy.loadScreenShot.text")); // NOI18N
    loadScreenShot.addActionListener(this::loadScreenShotActionPerformed);
    fileMenu.add(loadScreenShot);

    saveScreenShot.setText(bundle.getString("JSpeccy.saveScreenShot.text")); // NOI18N
    saveScreenShot.addActionListener(this::saveScreenShotActionPerformed);
    fileMenu.add(saveScreenShot);
    fileMenu.add(jSeparator1);

    recentFilesMenu.setText(bundle.getString("JSpeccy.recentFilesMenu.text")); // NOI18N

    recentFileMenu0.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_1, java.awt.event.InputEvent.ALT_DOWN_MASK));
    recentFileMenu0.setText(bundle.getString("JSpeccy.recentFileMenu0.text")); // NOI18N
    recentFileMenu0.setEnabled(false);
    recentFileMenu0.addActionListener(this::recentFileMenu0ActionPerformed);
    recentFilesMenu.add(recentFileMenu0);

    recentFileMenu1.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_2, java.awt.event.InputEvent.ALT_DOWN_MASK));
    recentFileMenu1.setText(bundle.getString("JSpeccy.recentFileMenu0.text")); // NOI18N
    recentFileMenu1.setEnabled(false);
    recentFileMenu1.addActionListener(this::recentFileMenu1ActionPerformed);
    recentFilesMenu.add(recentFileMenu1);

    recentFileMenu2.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_3, java.awt.event.InputEvent.ALT_DOWN_MASK));
    recentFileMenu2.setText(bundle.getString("JSpeccy.recentFileMenu0.text")); // NOI18N
    recentFileMenu2.setEnabled(false);
    recentFileMenu2.addActionListener(this::recentFileMenu2ActionPerformed);
    recentFilesMenu.add(recentFileMenu2);

    recentFileMenu3.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_4, java.awt.event.InputEvent.ALT_DOWN_MASK));
    recentFileMenu3.setText(bundle.getString("JSpeccy.recentFileMenu0.text")); // NOI18N
    recentFileMenu3.setEnabled(false);
    recentFileMenu3.addActionListener(this::recentFileMenu3ActionPerformed);
    recentFilesMenu.add(recentFileMenu3);

    recentFileMenu4.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_5, java.awt.event.InputEvent.ALT_DOWN_MASK));
    recentFileMenu4.setText(bundle.getString("JSpeccy.recentFileMenu0.text")); // NOI18N
    recentFileMenu4.setEnabled(false);
    recentFileMenu4.addActionListener(this::recentFileMenu4ActionPerformed);
    recentFilesMenu.add(recentFileMenu4);

    fileMenu.add(recentFilesMenu);
    fileMenu.add(jSeparator7);

    thisIsTheEndMyFriend.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_F4, java.awt.event.InputEvent.ALT_DOWN_MASK));
    thisIsTheEndMyFriend.setText(bundle.getString("JSpeccy.thisIsTheEndMyFriend.text")); // NOI18N
    thisIsTheEndMyFriend.addActionListener(this::thisIsTheEndMyFriendActionPerformed);
    fileMenu.add(thisIsTheEndMyFriend);

    mainMenuBar.add(fileMenu);

    optionsMenu.setText(bundle.getString("JSpeccy.optionsMenu.text")); // NOI18N

    doubleSizeOption.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_Z, java.awt.event.InputEvent.ALT_DOWN_MASK));
    doubleSizeOption.setText(bundle.getString("JSpeccy.doubleSizeOption.text")); // NOI18N
    doubleSizeOption.addActionListener(this::doubleSizeOptionActionPerformed);
    optionsMenu.add(doubleSizeOption);

    zoomMethodOptionMenu.setText(bundle.getString("JSpeccy.zoomMethodOptionMenu.text")); // NOI18N

    zoomMethodButtonGroup.add(standardZoom);
    standardZoom.setSelected(true);
    standardZoom.setText(bundle.getString("JSpeccy.standardZoom.text")); // NOI18N
    standardZoom.addActionListener(this::standardZoomActionPerformed);
    zoomMethodOptionMenu.add(standardZoom);

    zoomMethodButtonGroup.add(bilinearZoom);
    bilinearZoom.setText(bundle.getString("JSpeccy.bilinearZoom.text")); // NOI18N
    bilinearZoom.addActionListener(this::bilinearZoomActionPerformed);
    zoomMethodOptionMenu.add(bilinearZoom);

    zoomMethodButtonGroup.add(bicubicZoom);
    bicubicZoom.setText(bundle.getString("JSpeccy.bicubicZoom.text")); // NOI18N
    bicubicZoom.addActionListener(this::bicubicZoomActionPerformed);
    zoomMethodOptionMenu.add(bicubicZoom);

    optionsMenu.add(zoomMethodOptionMenu);

    borderSizeOptionMenu.setText(bundle.getString("JSpeccy.borderSizeOptionMenu.text")); // NOI18N

    borderSizeButtonGroup.add(noBorder);
    noBorder.setText(bundle.getString("JSpeccy.noBorder.text")); // NOI18N
    noBorder.addActionListener(this::noBorderActionPerformed);
    borderSizeOptionMenu.add(noBorder);

    borderSizeButtonGroup.add(standardBorder);
    standardBorder.setSelected(true);
    standardBorder.setText(bundle.getString("JSpeccy.standardBorder.text")); // NOI18N
    standardBorder.addActionListener(this::standardBorderActionPerformed);
    borderSizeOptionMenu.add(standardBorder);

    borderSizeButtonGroup.add(fullBorder);
    fullBorder.setText(bundle.getString("JSpeccy.fullBorder.text")); // NOI18N
    fullBorder.addActionListener(this::fullBorderActionPerformed);
    borderSizeOptionMenu.add(fullBorder);

    borderSizeButtonGroup.add(hugeBorder);
    hugeBorder.setText(bundle.getString("JSpeccy.hugeBorder.text")); // NOI18N
    hugeBorder.addActionListener(this::hugeBorderActionPerformed);
    borderSizeOptionMenu.add(hugeBorder);

    optionsMenu.add(borderSizeOptionMenu);

    filtersOptionMenu.setText(bundle.getString("JSpeccy.filtersOptionMenu.text")); // NOI18N

    filtersButtonGroup.add(noneFilter);
    noneFilter.setSelected(true);
    noneFilter.setText(bundle.getString("JSpeccy.noneFilter.text")); // NOI18N
    noneFilter.addActionListener(this::noneFilterActionPerformed);
    filtersOptionMenu.add(noneFilter);

    filtersButtonGroup.add(palTvFilter);
    palTvFilter.setText(bundle.getString("JSpeccy.palTvFilter.text")); // NOI18N
    palTvFilter.addActionListener(this::palTvFilterActionPerformed);
    filtersOptionMenu.add(palTvFilter);

    filtersButtonGroup.add(rgbFilter);
    rgbFilter.setText(bundle.getString("JSpeccy.rgbFilter.text")); // NOI18N
    rgbFilter.addActionListener(this::rgbFilterActionPerformed);
    filtersOptionMenu.add(rgbFilter);
    filtersOptionMenu.add(jSeparator20);

    scanlinesFilter.setText(bundle.getString("JSpeccy.scanlinesFilter.text")); // NOI18N
    scanlinesFilter.addActionListener(this::scanlinesFilterActionPerformed);
    filtersOptionMenu.add(scanlinesFilter);

    optionsMenu.add(filtersOptionMenu);
    optionsMenu.add(jSeparator19);

    joystickOptionMenu.setText(bundle.getString("JSpeccy.joystickOptionMenu.text")); // NOI18N

    joystickButtonGroup.add(noneJoystick);
    noneJoystick.setSelected(true);
    noneJoystick.setText(bundle.getString("JSpeccy.noneJoystick.text")); // NOI18N
    noneJoystick.addActionListener(this::noneJoystickActionPerformed);
    joystickOptionMenu.add(noneJoystick);

    joystickButtonGroup.add(kempstonJoystick);
    kempstonJoystick.setText(bundle.getString("JSpeccy.kempstonJoystick.text")); // NOI18N
    kempstonJoystick.addActionListener(this::kempstonJoystickActionPerformed);
    joystickOptionMenu.add(kempstonJoystick);

    joystickButtonGroup.add(sinclair1Joystick);
    sinclair1Joystick.setText(bundle.getString("JSpeccy.sinclair1Joystick.text")); // NOI18N
    sinclair1Joystick.addActionListener(this::sinclair1JoystickActionPerformed);
    joystickOptionMenu.add(sinclair1Joystick);

    joystickButtonGroup.add(sinclair2Joystick);
    sinclair2Joystick.setText(bundle.getString("JSpeccy.sinclair2Joystick.text")); // NOI18N
    sinclair2Joystick.addActionListener(this::sinclair2JoystickActionPerformed);
    joystickOptionMenu.add(sinclair2Joystick);

    joystickButtonGroup.add(cursorJoystick);
    cursorJoystick.setText(bundle.getString("JSpeccy.cursorJoystick.text")); // NOI18N
    cursorJoystick.addActionListener(this::cursorJoystickActionPerformed);
    joystickOptionMenu.add(cursorJoystick);

    joystickButtonGroup.add(fullerJoystick);
    fullerJoystick.setText(bundle.getString("JSpeccy.fullerJoystick.text")); // NOI18N
    fullerJoystick.addActionListener(this::fullerJoystickActionPerformed);
    joystickOptionMenu.add(fullerJoystick);

    optionsMenu.add(joystickOptionMenu);
    optionsMenu.add(jSeparator18);

    settingsOptionsMenu.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_F4, 0));
    settingsOptionsMenu.setText(bundle.getString("JSpeccy.settings.text")); // NOI18N
    settingsOptionsMenu.addActionListener(this::settingsOptionsMenuActionPerformed);
    optionsMenu.add(settingsOptionsMenu);

    mainMenuBar.add(optionsMenu);

    machineMenu.setText(bundle.getString("JSpeccy.machineMenu.text")); // NOI18N
    machineMenu.addActionListener(this::silenceSoundToggleButtonActionPerformed);

    pauseMachineMenu.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_PAUSE, 0));
    pauseMachineMenu.setText(bundle.getString("JSpeccy.pauseMachineMenu.text")); // NOI18N
    pauseMachineMenu.addActionListener(this::pauseMachineMenuActionPerformed);
    machineMenu.add(pauseMachineMenu);

    silenceMachineMenu.setText(bundle.getString("JSpeccy.silenceMachineMenu.text")); // NOI18N
    silenceMachineMenu.addActionListener(this::silenceSoundToggleButtonActionPerformed);
    machineMenu.add(silenceMachineMenu);
    machineMenu.add(jSeparator17);

    resetMachineMenu.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_F5, 0));
    resetMachineMenu.setText(bundle.getString("JSpeccy.resetMachineMenu.text")); // NOI18N
    resetMachineMenu.addActionListener(this::resetMachineMenuActionPerformed);
    machineMenu.add(resetMachineMenu);

    hardResetMachineMenu.setText(bundle.getString("JSpeccy.hardResetMachineMenu.text")); // NOI18N
    hardResetMachineMenu.addActionListener(this::hardResetSpectrumButtonActionPerformed);
    machineMenu.add(hardResetMachineMenu);

    nmiMachineMenu.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_F5, java.awt.event.InputEvent.CTRL_DOWN_MASK));
    nmiMachineMenu.setText(bundle.getString("JSpeccy.nmiMachineMenu.text")); // NOI18N
    nmiMachineMenu.addActionListener(this::nmiMachineMenuActionPerformed);
    machineMenu.add(nmiMachineMenu);
    machineMenu.add(jSeparator3);

    pokeMachineMenu.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_P, java.awt.event.InputEvent.ALT_DOWN_MASK));
    pokeMachineMenu.setText(bundle.getString("JSpeccy.pokeMachineMenu.text")); // NOI18N
    pokeMachineMenu.addActionListener(this::pokeMachineMenuActionPerformed);
    machineMenu.add(pokeMachineMenu);

    memoryBrowserMachineMenu.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_H, java.awt.event.InputEvent.ALT_DOWN_MASK));
    memoryBrowserMachineMenu.setText(bundle.getString("JSpeccy.memoryBrowserMachineMenu.text")); // NOI18N
    memoryBrowserMachineMenu.addActionListener(this::memoryBrowserMachineMenuActionPerformed);
    machineMenu.add(memoryBrowserMachineMenu);
    machineMenu.add(jSeparator14);

    hardwareMachineMenu.setText(bundle.getString("JSpeccy.hardwareMachineMenu.text")); // NOI18N

    hardwareButtonGroup.add(spec16kHardware);
    spec16kHardware.setText(bundle.getString("JSpeccy.spec16kHardware.text")); // NOI18N
    spec16kHardware.addActionListener(this::spec16kHardwareActionPerformed);
    hardwareMachineMenu.add(spec16kHardware);

    hardwareButtonGroup.add(spec48kHardware);
    spec48kHardware.setSelected(true);
    spec48kHardware.setText(bundle.getString("JSpeccy.spec48kHardware.text")); // NOI18N
    spec48kHardware.addActionListener(this::spec48kHardwareActionPerformed);
    hardwareMachineMenu.add(spec48kHardware);

    hardwareButtonGroup.add(spec128kHardware);
    spec128kHardware.setText(bundle.getString("JSpeccy.spec128kHardware.text")); // NOI18N
    spec128kHardware.addActionListener(this::spec128kHardwareActionPerformed);
    hardwareMachineMenu.add(spec128kHardware);

    hardwareButtonGroup.add(specPlus2Hardware);
    specPlus2Hardware.setText(bundle.getString("JSpeccy.specPlus2Hardware.text")); // NOI18N
    specPlus2Hardware.addActionListener(this::specPlus2HardwareActionPerformed);
    hardwareMachineMenu.add(specPlus2Hardware);

    hardwareButtonGroup.add(specPlus2AHardware);
    specPlus2AHardware.setText(bundle.getString("JSpeccy.specPlus2AHardware.text")); // NOI18N
    specPlus2AHardware.addActionListener(this::specPlus2AHardwareActionPerformed);
    hardwareMachineMenu.add(specPlus2AHardware);

    hardwareButtonGroup.add(specPlus3Hardware);
    specPlus3Hardware.setText(bundle.getString("JSpeccy.specPlus3Hardware.text")); // NOI18N
    specPlus3Hardware.addActionListener(this::specPlus3HardwareActionPerformed);
    hardwareMachineMenu.add(specPlus3Hardware);

    machineMenu.add(hardwareMachineMenu);

    mainMenuBar.add(machineMenu);

    mediaMenu.setText(bundle.getString("JSpeccy.mediaMenu.text")); // NOI18N

    tapeMediaMenu.setText(bundle.getString("JSpeccy.tapeMediaMenu.text")); // NOI18N

    openTapeMediaMenu.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_F7, 0));
    openTapeMediaMenu.setText(bundle.getString("JSpeccy.openTapeMediaMenu.text")); // NOI18N
    openTapeMediaMenu.addActionListener(this::openTapeMediaMenuActionPerformed);
    tapeMediaMenu.add(openTapeMediaMenu);

    playTapeMediaMenu.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_F8, 0));
    playTapeMediaMenu.setText(bundle.getString("JSpeccy.playTapeMediaMenu.text")); // NOI18N
    playTapeMediaMenu.setEnabled(false);
    playTapeMediaMenu.addActionListener(this::playTapeMediaMenuActionPerformed);
    tapeMediaMenu.add(playTapeMediaMenu);

    browserTapeMediaMenu.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_T, java.awt.event.InputEvent.ALT_DOWN_MASK));
    browserTapeMediaMenu.setText(bundle.getString("JSpeccy.browserTapeMediaMenu.text")); // NOI18N
    browserTapeMediaMenu.addActionListener(this::browserTapeMediaMenuActionPerformed);
    tapeMediaMenu.add(browserTapeMediaMenu);

    rewindTapeMediaMenu.setText(bundle.getString("JSpeccy.rewindTapeMediaMenu.text")); // NOI18N
    rewindTapeMediaMenu.setEnabled(false);
    rewindTapeMediaMenu.addActionListener(this::rewindTapeMediaMenuActionPerformed);
    tapeMediaMenu.add(rewindTapeMediaMenu);

    ejectTapeMediaMenu.setText(bundle.getString("JSpeccy.ejectTapeMediaMenu.text")); // NOI18N
    ejectTapeMediaMenu.setEnabled(false);
    ejectTapeMediaMenu.addActionListener(this::tapeBrowserButtonEjectActionPerformed);
    tapeMediaMenu.add(ejectTapeMediaMenu);
    tapeMediaMenu.add(jSeparator5);

    createTapeMediaMenu.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_F6, 0));
    createTapeMediaMenu.setText(bundle.getString("JSpeccy.createTapeMediaMenu.text")); // NOI18N
    createTapeMediaMenu.addActionListener(this::createTapeMediaMenuActionPerformed);
    tapeMediaMenu.add(createTapeMediaMenu);

    clearTapeMediaMenu.setText(bundle.getString("JSpeccy.clearTapeMediaMenu.text")); // NOI18N
    clearTapeMediaMenu.setEnabled(false);
    clearTapeMediaMenu.addActionListener(this::clearTapeMediaMenuActionPerformed);
    tapeMediaMenu.add(clearTapeMediaMenu);
    tapeMediaMenu.add(jSeparator6);

    recordStartTapeMediaMenu.setText(bundle.getString("JSpeccy.recordStartTapeMediaMenu.text")); // NOI18N
    recordStartTapeMediaMenu.setEnabled(false);
    recordStartTapeMediaMenu.addActionListener(this::recordStartTapeMediaMenuActionPerformed);
    tapeMediaMenu.add(recordStartTapeMediaMenu);

    recordStopTapeMediaMenu.setText(bundle.getString("JSpeccy.recordStopTapeMediaMenu.text")); // NOI18N
    recordStopTapeMediaMenu.setEnabled(false);
    recordStopTapeMediaMenu.addActionListener(this::recordStopTapeMediaMenuActionPerformed);
    tapeMediaMenu.add(recordStopTapeMediaMenu);
    tapeMediaMenu.add(jSeparator13);

    reloadTapeMediaMenu.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_F7, java.awt.event.InputEvent.CTRL_DOWN_MASK));
    reloadTapeMediaMenu.setText(bundle.getString("JSpeccy.reloadTapeMediaMenu.text")); // NOI18N
    reloadTapeMediaMenu.setEnabled(false);
    reloadTapeMediaMenu.addActionListener(this::reloadTapeMediaMenuActionPerformed);
    tapeMediaMenu.add(reloadTapeMediaMenu);

    mediaMenu.add(tapeMediaMenu);
    mediaMenu.add(jSeparator8);

    IF1MediaMenu.setText(bundle.getString("JSpeccy.IF1MediaMenu.text")); // NOI18N

    microdrivesIF1MediaMenu.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_M, java.awt.event.InputEvent.ALT_DOWN_MASK));
    microdrivesIF1MediaMenu.setText(bundle.getString("JSpeccy.microdrivesIF1MediaMenu.text")); // NOI18N
    microdrivesIF1MediaMenu.addActionListener(this::microdrivesIF1MediaMenuActionPerformed);
    IF1MediaMenu.add(microdrivesIF1MediaMenu);

    mediaMenu.add(IF1MediaMenu);
    mediaMenu.add(jSeparator9);

    IF2MediaMenu.setText(bundle.getString("JSpeccy.IF2MediaMenu.text")); // NOI18N

    insertIF2RomMediaMenu.setText(bundle.getString("JSpeccy.insertIF2RomMediaMenu.text")); // NOI18N
    insertIF2RomMediaMenu.addActionListener(this::insertIF2RomMediaMenuActionPerformed);
    IF2MediaMenu.add(insertIF2RomMediaMenu);

    extractIF2RomMediaMenu.setText(bundle.getString("JSpeccy.extractIF2RomMediaMenu.text")); // NOI18N
    extractIF2RomMediaMenu.setEnabled(false);
    extractIF2RomMediaMenu.addActionListener(this::extractIF2RomMediaMenuActionPerformed);
    IF2MediaMenu.add(extractIF2RomMediaMenu);

    mediaMenu.add(IF2MediaMenu);

    mainMenuBar.add(mediaMenu);

    helpMenu.setText(bundle.getString("JSpeccy.helpMenu.text")); // NOI18N

    imageHelpMenu.setAccelerator(javax.swing.KeyStroke.getKeyStroke(java.awt.event.KeyEvent.VK_F1, 0));
    imageHelpMenu.setText(bundle.getString("JSpeccy.imageHelpMenu.text")); // NOI18N
    imageHelpMenu.addActionListener(this::imageHelpMenuActionPerformed);
    helpMenu.add(imageHelpMenu);

    aboutHelpMenu.setText(bundle.getString("JSpeccy.aboutHelpMenu.text")); // NOI18N
    aboutHelpMenu.addActionListener(this::aboutHelpMenuActionPerformed);
    helpMenu.add(aboutHelpMenu);

    mainMenuBar.add(helpMenu);

    setJMenuBar(mainMenuBar);

    pack();
    }// </editor-fold>//GEN-END:initComponents

    /** Opens the append-only remote game picker and forwards an approved file to the shared loader. */
    private void openRemoteSnapshotActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_openRemoteSnapshotActionPerformed

        try (RemoteRestFileSystemView fileSystemView = new RemoteRestFileSystemView(zxinfoService)) {
            RemoteSnapshotChooser fileChooser = new RemoteSnapshotChooser(this, fileSystemView, dispatcher,
                    List.of(allSnapTapeExtension, snapshotExtension, tapeExtension,
                            RemoteSnapshotChooser.PERFECT_TAPE_FILE_FILTER, createTapeExtension),
                    allSnapTapeExtension,
                    currentFileSnapshot instanceof RemoteRestFile remoteFile ? remoteFile : null);
            stopEmulation();
            File selectedFile = fileChooser.showDialog();
            if (selectedFile != null) {
                // The snapshot/tape read is file/network I/O: run it off the EDT and resume on the
                // EDT once it finishes. The remote file keeps its own URL, so closing the chooser's
                // filesystem view here does not affect the load.
                dispatcher.runAsync(() -> openSelectedSnapshotFile(selectedFile), this::startEmulation);
                return;
            }
            startEmulation();
        }
    }//GEN-LAST:event_openRemoteSnapshotActionPerformed

    private void openSnapshotActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_openSnapshotActionPerformed

        JFileChooser fileChooser = new JFileChooser(settings.getRecentFilesSettings().getLastSnapshotDir());
        doOpenSnapshotActionPerformed(fileChooser);
    }//GEN-LAST:event_openSnapshotActionPerformed

    /** Configures and displays the local snapshot chooser, then dispatches its selection to the common loader. */
    private void doOpenSnapshotActionPerformed(final JFileChooser fileChooser) {

        fileChooser.addChoosableFileFilter(allSnapTapeExtension);
        fileChooser.addChoosableFileFilter(snapshotExtension);
        fileChooser.addChoosableFileFilter(tapeExtension);
        fileChooser.addChoosableFileFilter(createTapeExtension);
        fileChooser.setFileFilter(allSnapTapeExtension);

        if (currentFileSnapshot != null) {
            fileChooser.setSelectedFile(currentFileSnapshot);
        }

        stopEmulation();

        int status = fileChooser.showOpenDialog(getContentPane());
        if (status == JFileChooser.APPROVE_OPTION) {
            // The snapshot/tape read is file I/O: run it off the EDT and resume on the EDT once it
            // finishes, keeping the machine paused until then.
            File selected = fileChooser.getSelectedFile();
            dispatcher.runAsync(() -> openSelectedSnapshotFile(selected), this::startEmulation);
            return;
        }

        startEmulation();
    }

    /** Loads an approved snapshot or tape and updates the recent-file, directory, and emulator state. */
    private void openSelectedSnapshotFile(final File selectedFile) {

        if (selectedFile == null) {
            return;
        }

        currentFileSnapshot = selectedFile;
        settings.getRecentFilesSettings().setLastSnapshotDir(currentFileSnapshot.getParent());

        if (snapshotExtension.accept(currentFileSnapshot)) {
            runOnEdt(() -> recentFilesMgr.addRecentFile(currentFileSnapshot));
            if (currentFileSnapshot.getName().toLowerCase(java.util.Locale.ROOT).endsWith(".rzx")) {
                loadSnapshotFile(currentFileSnapshot);
                return;
            }
            try {
                SnapshotFile snap = SnapshotFactory.getSnapshot(currentFileSnapshot);
                SpectrumState snapState = currentFileSnapshot instanceof RemoteRestFile remoteFile
                        && snap instanceof SnapshotZ80
                        ? RemoteSnapshotLoader.load(remoteFile)
                        : snap.load(currentFileSnapshot);
                if (snap instanceof SnapshotSZX snapSZX) {
                    if (snapSZX.isTapeEmbedded()) {
                        tape.eject();
                        tape.insertEmbeddedTape(snapSZX.getTapeName(), snapSZX.getTapeExtension(),
                                snapSZX.getTapeData(), snapSZX.getTapeBlock());
                    }

                    if (snapSZX.isTapeLinked()) {
                        File tapeLink = new File(snapSZX.getTapeName());

                        if (tapeLink.exists()) {
                            tape.eject();
                            tape.insert(tapeLink);
                            tape.setSelectedBlock(snapSZX.getTapeBlock());
                        } else {
                            // Never ignore a missing linked tape silently: report it on the EDT and
                            // offer to locate it.
                            final String missingTape = snapSZX.getTapeName();
                            runOnEdt(() -> promptMissingLinkedTape(missingTape));
                        }
                    }
                }

                spectrum.setSpectrumState(snapState);
            } catch (SnapshotException excpt) {
                ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle");
                String message = bundle.getString(excpt.getMessage());
                String title = bundle.getString("SNAPSHOT_LOAD_ERROR");
                runOnEdt(() -> JOptionPane.showMessageDialog(this, message, title,
                        JOptionPane.ERROR_MESSAGE));
            }
        } else {
            currentFileTape = selectedFile;
            settings.getRecentFilesSettings().setLastTapeDir(currentFileTape.getParent());
            loadTapeFile(currentFileTape);
        }
    }

    private void thisIsTheEndMyFriendActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_thisIsTheEndMyFriendActionPerformed
        exitEmulator();
    }//GEN-LAST:event_thisIsTheEndMyFriendActionPerformed

    private void doubleSizeOptionActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_doubleSizeOptionActionPerformed
        Object source = evt.getSource();
        if( source instanceof javax.swing.JCheckBoxMenuItem )
            doubleSizeToggleButton.setSelected(doubleSizeOption.isSelected());
        else
            doubleSizeOption.setSelected(doubleSizeToggleButton.isSelected());

        settings.getSpectrumSettings().setZoomed(doubleSizeOption.isSelected());

        if (settings.getSpectrumSettings().isZoomed()) {
            jscr.setZoom(settings.getSpectrumSettings().getZoom());
        } else {
            jscr.setZoom(1);
        }

        spectrum.invalidateScreen(true);
        pack();
    }//GEN-LAST:event_doubleSizeOptionActionPerformed

    private void pauseMachineMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_pauseMachineMenuActionPerformed
        Object source = evt.getSource();
        if (source instanceof javax.swing.JCheckBoxMenuItem) {
            pauseToggleButton.setSelected(pauseMachineMenu.isSelected());
        } else {
            pauseMachineMenu.setSelected(pauseToggleButton.isSelected());
        }

        if (pauseMachineMenu.isSelected()) {
            stopEmulation();
        } else {
            startEmulation();
        }
    }//GEN-LAST:event_pauseMachineMenuActionPerformed

    private void resetMachineMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_resetMachineMenuActionPerformed
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N

        if (!settings.getEmulatorSettings().isConfirmActions()) {
            emulatorService.lifecycle().requestReset();
            return;
        }

        stopEmulation();

        int ret = JOptionPane.showConfirmDialog(getContentPane(),
                  bundle.getString("RESET_SPECTRUM_CONFIRM"), bundle.getString("RESET_SPECTRUM"),
                  JOptionPane.YES_NO_OPTION, JOptionPane.QUESTION_MESSAGE); // NOI18N

        if( ret == JOptionPane.YES_OPTION )
            emulatorService.lifecycle().requestReset();

        startEmulation();
    }//GEN-LAST:event_resetMachineMenuActionPerformed

    private void silenceSoundToggleButtonActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_silenceSoundToggleButtonActionPerformed
        Object source = evt.getSource();
        if( source instanceof javax.swing.JToggleButton )
            silenceMachineMenu.setSelected(silenceSoundToggleButton.isSelected());
        else
            silenceSoundToggleButton.setSelected(silenceMachineMenu.isSelected());

        emulatorService.lifecycle().setMuted(silenceSoundToggleButton.isSelected());
    }//GEN-LAST:event_silenceSoundToggleButtonActionPerformed

    private void playTapeMediaMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_playTapeMediaMenuActionPerformed
        if (tape.isTapePlaying()) {
            emulatorService.tapes().stopTape();
        } else {
            playTapeMedia();
        }
    }//GEN-LAST:event_playTapeMediaMenuActionPerformed

    private void openTapeMediaMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_openTapeMediaMenuActionPerformed

        if( openTapeDlg == null ) {
            openTapeDlg = new JFileChooser(
                    settings.getRecentFilesSettings().getLastTapeDir());
            openTapeDlg.addChoosableFileFilter(tapeExtension);
            openTapeDlg.addChoosableFileFilter(createTapeExtension);
            openTapeDlg.setFileFilter(tapeExtension);
        }
        else
            openTapeDlg.setSelectedFile(currentFileTape);

        stopEmulation();

        int status = openTapeDlg.showOpenDialog(getContentPane());
        if (status == JFileChooser.APPROVE_OPTION) {
            currentFileTape = openTapeDlg.getSelectedFile();
            settings.getRecentFilesSettings().setLastTapeDir(
                    currentFileTape.getParent());
            // The tape read is file I/O: run it off the EDT and resume on the EDT once it finishes.
            File target = currentFileTape;
            dispatcher.runAsync(() -> loadTapeFile(target), this::startEmulation);
            return;
        }

        startEmulation();
    }//GEN-LAST:event_openTapeMediaMenuActionPerformed

    private void rewindTapeMediaMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_rewindTapeMediaMenuActionPerformed
        tape.rewind();
    }//GEN-LAST:event_rewindTapeMediaMenuActionPerformed

    private void imageHelpMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_imageHelpMenuActionPerformed
        keyboardHelper.setResizable(false);
        keyboardHelper.pack();
        keyboardHelper.setLocationRelativeTo(jscr);
        keyboardHelper.setVisible(true);
    }//GEN-LAST:event_imageHelpMenuActionPerformed

    private void aboutHelpMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_aboutHelpMenuActionPerformed
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N

        stopEmulation();

        String aboutMessage = bundlePropertyResolver.resolvePlaceholders(bundle.getString("ABOUT_MESSAGE"), environment);
        String aboutTitle = bundle.getString("ABOUT_TITLE");
        ImageIcon icon = new ImageIcon(Objects.requireNonNull(getClass().getResource("/icons/JSpeccy64x64.png")));
        JOptionPane.showMessageDialog(getContentPane(), aboutMessage, aboutTitle, JOptionPane.INFORMATION_MESSAGE, icon);

        startEmulation();
    }//GEN-LAST:event_aboutHelpMenuActionPerformed

    private void nmiMachineMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_nmiMachineMenuActionPerformed
        spectrum.triggerNMI();
    }//GEN-LAST:event_nmiMachineMenuActionPerformed

    private void closeKeyboardHelperActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_closeKeyboardHelperActionPerformed
        keyboardHelper.setVisible(false);
    }//GEN-LAST:event_closeKeyboardHelperActionPerformed

    /**
     * Prompt the user for a file name to save a snapshot.
     * <p>
     * NOTE: we need to recreate the file chooser every time the user wishes to save a snapshot as there is no reliable
     * way, that works across operating systems, of clearing the file name from the dialog box before the dialog can be
     * used again for a second time.
     *
     * @param evt AWT action event
     */
    private void saveSnapshotActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_saveSnapshotActionPerformed
        JFileChooser saveSnapshotDlg = new JFileChooser(currentDirSaveSnapshot);
        saveSnapshotDlg.addChoosableFileFilter(snapshotExtension);
        saveSnapshotDlg.setFileFilter(saveSnapshotExtension);
        currentDirSaveSnapshot = saveSnapshotDlg.getCurrentDirectory();

        stopEmulation();

        int status = saveSnapshotDlg.showSaveDialog(getContentPane());
        if (status == JFileChooser.APPROVE_OPTION) {
            currentDirSaveSnapshot = saveSnapshotDlg.getCurrentDirectory();
            if (!snapshotExtension.accept(saveSnapshotDlg.getSelectedFile())) {
                String saveName = saveSnapshotDlg.getSelectedFile().getAbsolutePath() + ".szx";
                saveSnapshotDlg.setSelectedFile(new File(saveName));
            }

            SnapshotFile snap = SnapshotFactory.getSnapshot(saveSnapshotDlg.getSelectedFile());
            if (snap instanceof SnapshotSZX snapSZX && tape.getTapeFilename() != null) {
                tapeFilenameLabel.setText(tape.getTapeFilename().getName());
                ignoreRadioButton.setSelected(true);
                saveSzxTapeConfirmed = false;
                saveSzxTape.pack();
                saveSzxTape.setLocationRelativeTo(jscr);
                saveSzxTape.setVisible(true);
                if (!saveSzxTapeConfirmed) {
                    // Cancelled or dismissed: keep the snapshot untouched and resume the machine.
                    startEmulation();
                    return;
                }
                snapSZX.setTapeEmbedded(embeddedRadioButton.isSelected());
                snapSZX.setTapeLinked(linkedRadioButton.isSelected());
                if (snapSZX.isTapeEmbedded() || snapSZX.isTapeLinked()) {
                    snapSZX.setTapeName(tape.getTapeFilename().getAbsolutePath());
                    snapSZX.setTapeBlock(tape.getSelectedBlock());
                }
            }
            // The snapshot write is file I/O: run it off the EDT and resume on the EDT once it
            // finishes, keeping the machine paused until then.
            File target = saveSnapshotDlg.getSelectedFile();
            if (snap instanceof snapshots.SnapshotRZX) {
                dispatcher.runAsync(() -> {
                    service.dto.SnapshotSaveResult result = emulatorService.snapshots().save(target);
                    if (!result.success()) {
                        showMessageDialogOnEdt(result.error(),
                                ResourceBundle.getBundle("gui/Bundle").getString(
                                        "TIMEMACHINE_RECORDING_ERROR_TITLE"),
                                JOptionPane.ERROR_MESSAGE);
                    }
                }, this::startEmulation);
                return;
            }
            dispatcher.runAsync(() -> {
                try {
                    snap.save(target, spectrum.getSpectrumState());
                } catch (SnapshotException excpt) {
                    showMessageDialogOnEdt(
                            ResourceBundle.getBundle("gui/Bundle").getString(excpt.getMessage()),
                            ResourceBundle.getBundle("gui/Bundle").getString(
                                    "SNAPSHOT_SAVE_ERROR"), JOptionPane.ERROR_MESSAGE);
                }
            }, this::startEmulation);
            return;
        }

        startEmulation();
    }//GEN-LAST:event_saveSnapshotActionPerformed

    private void noneJoystickActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_noneJoystickActionPerformed

        spectrum.setJoystick(JoystickModel.NONE);
        noneJoystick.setSelected(true);

}//GEN-LAST:event_noneJoystickActionPerformed

    private void kempstonJoystickActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_kempstonJoystickActionPerformed

        spectrum.setJoystick(JoystickModel.KEMPSTON);
        kempstonJoystick.setSelected(true);

    }//GEN-LAST:event_kempstonJoystickActionPerformed

    private void sinclair1JoystickActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_sinclair1JoystickActionPerformed

        spectrum.setJoystick(JoystickModel.SINCLAIR1);
        sinclair1Joystick.setSelected(true);

    }//GEN-LAST:event_sinclair1JoystickActionPerformed

    private void sinclair2JoystickActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_sinclair2JoystickActionPerformed

        spectrum.setJoystick(JoystickModel.SINCLAIR2);
        sinclair2Joystick.setSelected(true);

    }//GEN-LAST:event_sinclair2JoystickActionPerformed

    private void cursorJoystickActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_cursorJoystickActionPerformed

        spectrum.setJoystick(JoystickModel.CURSOR);
        cursorJoystick.setSelected(true);

    }//GEN-LAST:event_cursorJoystickActionPerformed

    private void spec48kHardwareActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_spec48kHardwareActionPerformed
        selectHardwareModel(MachineTypes.SPECTRUM48K);
    }//GEN-LAST:event_spec48kHardwareActionPerformed

    private void spec128kHardwareActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_spec128kHardwareActionPerformed
        selectHardwareModel(MachineTypes.SPECTRUM128K);
    }//GEN-LAST:event_spec128kHardwareActionPerformed

    private void fastEmulationToggleButtonActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_fastEmulationToggleButtonActionPerformed
        if (fastEmulationToggleButton.isSelected())
            emulatorService.lifecycle().setSpeed(settings.getSpectrumSettings().getFramesInt());
        else
            emulatorService.lifecycle().setSpeed(1);
    }//GEN-LAST:event_fastEmulationToggleButtonActionPerformed

    private void browserTapeMediaMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_browserTapeMediaMenuActionPerformed
        tapeBrowserDialog.pack();
        tapeBrowserDialog.setLocationRelativeTo(jscr);
        tapeCatalog.doLayout();
        tapeBrowserDialog.setVisible(true);
        tapeBrowserDialog.repaint();
    }//GEN-LAST:event_browserTapeMediaMenuActionPerformed

    private void specPlus2HardwareActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_specPlus2HardwareActionPerformed
        selectHardwareModel(MachineTypes.SPECTRUMPLUS2);
    }//GEN-LAST:event_specPlus2HardwareActionPerformed

    private void specPlus2AHardwareActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_specPlus2AHardwareActionPerformed
        selectHardwareModel(MachineTypes.SPECTRUMPLUS2A);
    }//GEN-LAST:event_specPlus2AHardwareActionPerformed

    private void settingsOptionsMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_settingsOptionsMenuActionPerformed
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        int AYsoundMode = settings.getAY8912Settings().getSoundMode();
        boolean hifiSound = settings.getSpectrumSettings().isHifiSound();
        boolean muted = settings.getSpectrumSettings().isMutedSound();
        boolean zoomed = settings.getSpectrumSettings().isZoomed();
        boolean ayOn48k = settings.getSpectrumSettings().isAYEnabled48K();
        int zoom = settings.getSpectrumSettings().getZoom();

        stopEmulation();

        settingsDialog.showDialog(this, bundle.getString("SETTINGS_DIALOG_TITLE"));
        spectrum.loadConfigVars();

        if (muted != settings.getSpectrumSettings().isMutedSound()) {
            spectrum.muteSound(!muted);
            silenceMachineMenu.setSelected(!muted);
            silenceSoundToggleButton.setSelected(!muted);
        }

        if ((AYsoundMode != settings.getAY8912Settings().getSoundMode()
                || hifiSound != settings.getSpectrumSettings().isHifiSound()
                || ayOn48k != settings.getSpectrumSettings().isAYEnabled48K())
                && !spectrum.isMuteSound()) {
            spectrum.muteSound(true);
            spectrum.muteSound(false);
        }

        if (settings.getSpectrumSettings().isZoomed() != zoomed) {
            doubleSizeToggleButton.setSelected(settings.getSpectrumSettings().isZoomed());
            doubleSizeOption.setSelected(settings.getSpectrumSettings().isZoomed());
            jscr.setZoom(settings.getSpectrumSettings().isZoomed() ? settings.getSpectrumSettings().getZoom() : 1);
            spectrum.invalidateScreen(true);
            pack();
        } else {
            if (zoomed && zoom != settings.getSpectrumSettings().getZoom()) {
                jscr.setZoom(settings.getSpectrumSettings().getZoom());
                spectrum.invalidateScreen(true);
                pack();
            }
        }

        startEmulation();
    }//GEN-LAST:event_settingsOptionsMenuActionPerformed

    private void saveScreenShotActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_saveScreenShotActionPerformed

        if( saveImageDlg == null ) {
            saveImageDlg = new JFileChooser(System.getProperty("user.home"));
            saveImageDlg.addChoosableFileFilter(imageExtension);
            saveImageDlg.setFileFilter(imageExtension);
            currentDirSaveImage = saveImageDlg.getCurrentDirectory();
        }
        else {
            saveImageDlg.setCurrentDirectory(currentDirSaveImage);
            BasicFileChooserUI chooserUI = (BasicFileChooserUI) saveImageDlg.getUI();
            chooserUI.setFileName("");
        }

        stopEmulation();

        int status = saveImageDlg.showSaveDialog(getContentPane());
        if( status == JFileChooser.APPROVE_OPTION ) {
            currentDirSaveImage = saveImageDlg.getCurrentDirectory();
            File target;
            if (imageExtension.accept(saveImageDlg.getSelectedFile())) {
                target = saveImageDlg.getSelectedFile();
            } else {
                target = new File(saveImageDlg.getSelectedFile().getAbsolutePath() + ".scr");
            }
            // The screen write is file I/O: run it off the EDT and resume emulation on the EDT once
            // it finishes, so the image is still captured while the machine stays paused.
            dispatcher.runAsync(() -> spectrum.saveImage(target), this::startEmulation);
            return;
        }

        startEmulation();
    }//GEN-LAST:event_saveScreenShotActionPerformed

    private void createTapeMediaMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_createTapeMediaMenuActionPerformed
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N

        // Tape creation must use a dedicated save chooser: an open chooser reported an existing
        // filename as a "damaged tape", and reopening it after cancelling could dereference a
        // missing current tape (audit finding 20).
        if (createTapeDlg == null) {
            createTapeDlg = new JFileChooser(System.getProperty("user.home"));
            createTapeDlg.addChoosableFileFilter(createTapeExtension);
            createTapeDlg.setDialogTitle(bundle.getString("JSpeccy.createTapeTitle.text"));
        } else {
            File currentDir = currentFileTape != null ? currentFileTape.getParentFile() : null;
            if (currentDir != null) {
                createTapeDlg.setCurrentDirectory(currentDir);
            }
        }

        stopEmulation();

        createTapeDlg.setFileFilter(createTapeExtension);
        int status = createTapeDlg.showSaveDialog(this);
        if (status == JFileChooser.APPROVE_OPTION) {
            File target = createTapeDlg.getSelectedFile();
            if (target == null) {
                startEmulation();
                return;
            }
            if (!createTapeExtension.accept(target)) {
                // Keep the historical .tzx default when no known extension was resolved.
                target = new File(target.getAbsolutePath() + ".tzx");
            }
            // Confirm the final resolved filename before overwriting an existing file. Only an
            // explicit Yes replaces it; No, the window close and Escape all abort.
            final boolean targetExists = target.exists();
            final boolean overwriteConfirmed = targetExists && confirmTapeOverwrite(target);
            if (targetExists && !overwriteConfirmed) {
                startEmulation();
                return;
            }
            // Creating the file and inserting it are file I/O: run them off the EDT. The deck
            // events are marshalled to the EDT, and the current-tape, recent-file and error-dialog
            // side effects are queued there.
            File createdTarget = target;
            dispatcher.runAsync(() -> {
                ResourceBundle failBundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
                try {
                    if (!prepareTapeFileForCreation(createdTarget, overwriteConfirmed)) {
                        // Genuine race guard: the file reappeared between the removal and the
                        // creation. Report it as a creation failure instead of the misleading
                        // "damaged tape" message.
                        showMessageDialogOnEdt(
                                String.format(failBundle.getString("CREATE_TAPE_ERROR"),
                                        createdTarget.getPath()),
                                failBundle.getString("LOAD_TAPE_ERROR_TITLE"),
                                JOptionPane.ERROR_MESSAGE);
                        return;
                    }
                    tape.eject();
                    if (tape.insert(createdTarget)) {
                        // Record the current tape and recent file only after the empty tape was
                        // actually created and inserted, so a failure never leaves currentFileTape
                        // pointing at a file that was never inserted into the deck.
                        runOnEdt(() -> {
                            currentFileTape = createdTarget;
                            recentFilesMgr.addRecentFile(createdTarget);
                        });
                    } else {
                        showMessageDialogOnEdt(
                                String.format(failBundle.getString("LOAD_TAPE_ERROR"), createdTarget.getPath()),
                                failBundle.getString("LOAD_TAPE_ERROR_TITLE"), JOptionPane.ERROR_MESSAGE);
                    }
                } catch (IOException ex) {
                    Logger.getLogger(JSpeccy.class.getName()).log(Level.SEVERE, null, ex);
                    showMessageDialogOnEdt(
                            String.format(failBundle.getString("CREATE_TAPE_ERROR"), ex.getMessage()),
                            failBundle.getString("LOAD_TAPE_ERROR_TITLE"), JOptionPane.ERROR_MESSAGE);
                }
            }, this::startEmulation);
            return;
        }

        startEmulation();
    }//GEN-LAST:event_createTapeMediaMenuActionPerformed

    /**
     * Confirms replacing an existing tape file before tape creation overwrites it; only an
     * explicit Yes replaces it (audit finding 20).
     *
     * @param target the resolved file about to be created
     * @return {@code true} when the user explicitly confirmed the replacement
     */
    private boolean confirmTapeOverwrite(final File target) {

        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        int ret = JOptionPane.showConfirmDialog(this,
                String.format(bundle.getString("JSpeccy.createTapeOverwriteConfirm.text"),
                        target.getPath()),
                bundle.getString("JSpeccy.createTapeOverwriteTitle.text"),
                JOptionPane.YES_NO_OPTION, JOptionPane.WARNING_MESSAGE); // NOI18N
        return ConfirmationResult.fromOptionValue(ret).affirmative();
    }

    /**
     * Prepares the selected file for tape creation. {@link File#createNewFile()} never truncates or
     * replaces an existing file, so when the user confirmed replacing one, the old file is removed
     * first and creation then starts from a clean, empty deck. The {@code false} return is kept only
     * as a genuine race guard (the file reappearing between the removal and the creation), not as the
     * normal overwrite outcome (audit finding 20 follow-up).
     *
     * @param target             the resolved tape file to create
     * @param overwriteConfirmed whether the user explicitly confirmed replacing an existing file
     * @return {@code true} when the empty tape file exists after this call
     * @throws IOException when the old file cannot be removed
     */
    static boolean prepareTapeFileForCreation(final File target, final boolean overwriteConfirmed)
            throws IOException {

        if (overwriteConfirmed) {
            Files.deleteIfExists(target.toPath());
        }
        return target.createNewFile();
    }

    private void hardResetSpectrumButtonActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_hardResetSpectrumButtonActionPerformed
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N

        stopEmulation();

        if (settings.getEmulatorSettings().isConfirmActions()) {
            int ret = JOptionPane.showConfirmDialog(getContentPane(),
                    bundle.getString("HARD_RESET_CONFIRM"), bundle.getString("HARD_RESET_SPECTRUM"),
                    JOptionPane.YES_NO_OPTION, JOptionPane.QUESTION_MESSAGE); // NOI18N
            // Only an explicit Yes hard-resets; No, the window close button and Escape all abort.
            if (!ConfirmationResult.fromOptionValue(ret).affirmative()) {
                startEmulation();
                return;
            }
        }

        emulatorService.lifecycle().hardReset();
        switch (settings.getSpectrumSettings().getDefaultModel()) {
            case 0:
                spec16kHardware.setSelected(true);
                modelLabel.setToolTipText(MachineTypes.SPECTRUM16K.getLongModelName());
                modelLabel.setText(MachineTypes.SPECTRUM16K.getShortModelName());
                emulatorService.lifecycle().selectModel(MachineTypes.SPECTRUM16K);
                break;
            case 2:
                spec128kHardware.setSelected(true);
                modelLabel.setToolTipText(MachineTypes.SPECTRUM128K.getLongModelName());
                modelLabel.setText(MachineTypes.SPECTRUM128K.getShortModelName());
                emulatorService.lifecycle().selectModel(MachineTypes.SPECTRUM128K);
                break;
            case 3:
                specPlus2Hardware.setSelected(true);
                modelLabel.setToolTipText(MachineTypes.SPECTRUMPLUS2.getLongModelName());
                modelLabel.setText(MachineTypes.SPECTRUMPLUS2.getShortModelName());
                emulatorService.lifecycle().selectModel(MachineTypes.SPECTRUMPLUS2);
                break;
            case 4:
                specPlus2AHardware.setSelected(true);
                IF1MediaMenu.setEnabled(false);
                modelLabel.setToolTipText(MachineTypes.SPECTRUMPLUS2A.getLongModelName());
                modelLabel.setText(MachineTypes.SPECTRUMPLUS2A.getShortModelName());
                emulatorService.lifecycle().selectModel(MachineTypes.SPECTRUMPLUS2A);
                break;
            case 5:
                specPlus3Hardware.setSelected(true);
                IF1MediaMenu.setEnabled(false);
                modelLabel.setToolTipText(MachineTypes.SPECTRUMPLUS3.getLongModelName());
                modelLabel.setText(MachineTypes.SPECTRUMPLUS3.getShortModelName());
                emulatorService.lifecycle().selectModel(MachineTypes.SPECTRUMPLUS3);
                break;
            default:
                spec48kHardware.setSelected(true);
                modelLabel.setToolTipText(MachineTypes.SPECTRUM48K.getLongModelName());
                modelLabel.setText(MachineTypes.SPECTRUM48K.getShortModelName());
                emulatorService.lifecycle().selectModel(MachineTypes.SPECTRUM48K);
        }

        switch (settings.getKeyboardJoystickSettings().getJoystickModel()) {
            case 1:
                kempstonJoystick.setSelected(true);
                spectrum.setJoystick(JoystickModel.KEMPSTON);
                break;
            case 2:
                sinclair1Joystick.setSelected(true);
                spectrum.setJoystick(JoystickModel.SINCLAIR1);
                break;
            case 3:
                sinclair2Joystick.setSelected(true);
                spectrum.setJoystick(JoystickModel.SINCLAIR2);
                break;
            case 4:
                cursorJoystick.setSelected(true);
                spectrum.setJoystick(JoystickModel.CURSOR);
                break;
            default:
                noneJoystick.setSelected(true);
                spectrum.setJoystick(JoystickModel.NONE);
        }

        if (settings.getSpectrumSettings().getDefaultModel() < 4) {
            IF1MediaMenu.setEnabled(settings.getInterface1Settings().isConnectedIF1());
            IF2MediaMenu.setEnabled(true);
        } else {
            IF1MediaMenu.setEnabled(false);
            IF2MediaMenu.setEnabled(false);
        }

        startEmulation();
    }//GEN-LAST:event_hardResetSpectrumButtonActionPerformed

    private void clearTapeMediaMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_clearTapeMediaMenuActionPerformed
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        int ret = JOptionPane.showConfirmDialog(getContentPane(),
            bundle.getString("CLEAR_TAPE_CONFIRM"), bundle.getString("CLEAR_TAPE"),
            JOptionPane.YES_NO_OPTION, JOptionPane.QUESTION_MESSAGE); // NOI18N

        stopEmulation();

        if (ret == JOptionPane.YES_OPTION && tape.isTapeReady()) {
            // Deleting and recreating the file are file I/O: run them off the EDT. The deck events
            // are marshalled to the EDT and the error dialog is queued there.
            File tmp = tape.getTapeFilename();
            dispatcher.runAsync(() -> {
                try {
                    if (tmp.delete()) {
                        tape.eject();
                    }

                    if (tmp.createNewFile() && (!tape.insert(tmp))) {
                        showMessageDialogOnEdt(String.format(bundle.getString("LOAD_TAPE_ERROR"), tmp.getPath()),
                                bundle.getString("LOAD_TAPE_ERROR_TITLE"), JOptionPane.ERROR_MESSAGE);
                    }
                } catch (IOException ex) {
                    Logger.getLogger(JSpeccy.class.getName()).log(Level.SEVERE, null, ex);
                }
            }, this::startEmulation);
            return;
        }

        startEmulation();
    }//GEN-LAST:event_clearTapeMediaMenuActionPerformed

    private void spec16kHardwareActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_spec16kHardwareActionPerformed
        selectHardwareModel(MachineTypes.SPECTRUM16K);
    }//GEN-LAST:event_spec16kHardwareActionPerformed

    private void specPlus3HardwareActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_specPlus3HardwareActionPerformed
        selectHardwareModel(MachineTypes.SPECTRUMPLUS3);
    }//GEN-LAST:event_specPlus3HardwareActionPerformed

    private void recordStartTapeMediaMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_recordStartTapeMediaMenuActionPerformed

        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        if (!tape.isTapeReady()) {
            JOptionPane.showMessageDialog(this,
                bundle.getString("RECORD_START_ERROR"), bundle.getString("RECORD_START_TITLE"),
                JOptionPane.ERROR_MESSAGE); // NOI18N
        } else {
            if (!spectrum.startRecording()) {
                JOptionPane.showMessageDialog(this,
                bundle.getString("RECORD_START_FORMAT_ERROR"),
                    bundle.getString("RECORD_START_FORMAT_TITLE"),
                JOptionPane.ERROR_MESSAGE); // NOI18N
            }
        }

        playTapeMediaMenu.setSelected(false);
    }//GEN-LAST:event_recordStartTapeMediaMenuActionPerformed

    private void recordStopTapeMediaMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_recordStopTapeMediaMenuActionPerformed
        spectrum.stopRecording();
    }//GEN-LAST:event_recordStopTapeMediaMenuActionPerformed

    private void loadRecentFile(File fdopen) {
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N

        if (!fdopen.exists()) {
            showMessageDialogOnEdt(String.format(bundle.getString("RECENT_FILE_ERROR"), fdopen.getPath()),
                bundle.getString("RECENT_FILE_ERROR_TITLE"), JOptionPane.ERROR_MESSAGE); //NOI18N
            return;
        }

        if (snapshotExtension.accept(fdopen)) {

            stopEmulation();

            currentFileSnapshot = fdopen;
            // The snapshot read is file I/O: run it off the EDT and resume on the EDT once it
            // finishes, keeping the machine paused until then. The SZX tape insertion mutates the
            // deck, whose events are marshalled to the EDT by the tape listeners.
            final File target = fdopen;
            dispatcher.runAsync(() -> {
                try {
                    SnapshotFile snap = SnapshotFactory.getSnapshot(target);
                    SpectrumState snapState = snap.load(target);
                    if (snap instanceof SnapshotSZX snapSZX) {
                        if (snapSZX.isTapeEmbedded()) {
                            tape.eject();
                            tape.insertEmbeddedTape(snapSZX.getTapeName(), snapSZX.getTapeExtension(),
                                    snapSZX.getTapeData(), snapSZX.getTapeBlock());
                        }

                        if (snapSZX.isTapeLinked()) {
                            File tapeLink = new File(snapSZX.getTapeName());

                            if (tapeLink.exists()) {
                                tape.eject();
                                tape.insert(tapeLink);
                                tape.setSelectedBlock(snapSZX.getTapeBlock());
                            } else {
                                // Never ignore a missing linked tape silently: report it on the EDT
                                // and offer to locate it.
                                final String missingTape = snapSZX.getTapeName();
                                runOnEdt(() -> promptMissingLinkedTape(missingTape));
                            }
                        }
                    }
                    spectrum.setSpectrumState(snapState);
                } catch (SnapshotException excpt) {
                    showMessageDialogOnEdt(
                            ResourceBundle.getBundle("gui/Bundle").getString(excpt.getMessage()),
                            ResourceBundle.getBundle("gui/Bundle").getString(
                                    "SNAPSHOT_LOAD_ERROR"), JOptionPane.ERROR_MESSAGE);
                }
            }, this::startEmulation);

        } else {
            // The tape read is file I/O: run it off the EDT. The deck events are marshalled to the
            // EDT and the error dialog is queued there. currentFileTape is recorded on the EDT.
            final File target = fdopen;
            currentFileTape = target;
            dispatcher.runBackground(() -> {
                tape.eject();

                if (!tape.insert(target)) {
                    showMessageDialogOnEdt(String.format(bundle.getString("LOAD_TAPE_ERROR"), target.getPath()),
                        bundle.getString("LOAD_TAPE_ERROR_TITLE"), JOptionPane.ERROR_MESSAGE);
                } else {
                    if (settings.getTapeSettings().isAutoLoadTape()) {
                        spectrum.autoLoadTape();
                    }
                }
            });
        }
    }

    private void recentFileMenu0ActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_recentFileMenu0ActionPerformed
        loadRecentFile(recentFilesMgr.getRecentFile(0));
    }//GEN-LAST:event_recentFileMenu0ActionPerformed

    private void recentFileMenu1ActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_recentFileMenu1ActionPerformed
        loadRecentFile(recentFilesMgr.getRecentFile(1));
    }//GEN-LAST:event_recentFileMenu1ActionPerformed

    private void recentFileMenu2ActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_recentFileMenu2ActionPerformed
        loadRecentFile(recentFilesMgr.getRecentFile(2));
    }//GEN-LAST:event_recentFileMenu2ActionPerformed

    private void recentFileMenu3ActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_recentFileMenu3ActionPerformed
        loadRecentFile(recentFilesMgr.getRecentFile(3));
    }//GEN-LAST:event_recentFileMenu3ActionPerformed

    private void recentFileMenu4ActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_recentFileMenu4ActionPerformed
        loadRecentFile(recentFilesMgr.getRecentFile(4));
    }//GEN-LAST:event_recentFileMenu4ActionPerformed

    private void insertIF2RomMediaMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_insertIF2RomMediaMenuActionPerformed

        if (IF2RomDlg == null) {
            IF2RomDlg = new JFileChooser("/home/jsanchez/Spectrum");
            IF2RomDlg.addChoosableFileFilter(romExtension);
            IF2RomDlg.setFileFilter(romExtension);
            currentDirRom = IF2RomDlg.getCurrentDirectory();
        } else {
            IF2RomDlg.setCurrentDirectory(currentDirRom);
        }

        stopEmulation();

        int status = IF2RomDlg.showOpenDialog(getContentPane());
        if (status == JFileChooser.APPROVE_OPTION) {
            currentDirRom = IF2RomDlg.getCurrentDirectory();
            if (insertRomFile(IF2RomDlg.getSelectedFile())) {
                emulatorService.lifecycle().requestReset();
            }
        }

        startEmulation();
    }//GEN-LAST:event_insertIF2RomMediaMenuActionPerformed

    private void extractIF2RomMediaMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_extractIF2RomMediaMenuActionPerformed
        emulatorService.tapes().ejectRom();
        insertIF2RomMediaMenu.setEnabled(true);
        extractIF2RomMediaMenu.setEnabled(false);
        emulatorService.lifecycle().requestReset();
    }//GEN-LAST:event_extractIF2RomMediaMenuActionPerformed

    private void fullerJoystickActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_fullerJoystickActionPerformed
        spectrum.setJoystick(JoystickModel.FULLER);
        fullerJoystick.setSelected(true);
    }//GEN-LAST:event_fullerJoystickActionPerformed

    private void saveSzxCloseButtonActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_saveSzxCloseButtonActionPerformed
        // The dialog's explicit Save action: record the confirmation, then close. Every other way
        // of closing the dialog (Cancel button, window close button, Escape) leaves the flag false
        // and cancels the snapshot save.
        saveSzxTapeConfirmed = true;
        saveSzxTape.setVisible(false);
    }//GEN-LAST:event_saveSzxCloseButtonActionPerformed

    private void loadScreenShotActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_loadScreenShotActionPerformed

        if( loadImageDlg == null ) {
            loadImageDlg = new JFileChooser("/home/jsanchez/Spectrum");
            loadImageDlg.addChoosableFileFilter(screenExtension);
            loadImageDlg.setFileFilter(screenExtension);
            currentDirLoadImage = loadImageDlg.getCurrentDirectory();
        }
        else {
            loadImageDlg.setCurrentDirectory(currentDirLoadImage);
            BasicFileChooserUI chooserUI = (BasicFileChooserUI) loadImageDlg.getUI();
            chooserUI.setFileName("");
        }

        stopEmulation();

        int status = loadImageDlg.showOpenDialog(getContentPane());
        if( status == JFileChooser.APPROVE_OPTION ) {
            currentDirLoadImage = loadImageDlg.getCurrentDirectory();
            File target = loadImageDlg.getSelectedFile();
            // The screen load is file I/O: run it off the EDT and report failures and resume on the
            // EDT, keeping the machine paused until the load finishes.
            dispatcher.runAsync(() -> spectrum.loadScreen(target), loaded -> {
                if (!loaded) {
                    ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
                    JOptionPane.showMessageDialog(this, bundle.getString("LOAD_SCREEN_ERROR"),
                        bundle.getString("LOAD_SCREEN_ERROR_TITLE"), JOptionPane.ERROR_MESSAGE);
                }
                startEmulation();
            });
            return;
        }

        startEmulation();
    }//GEN-LAST:event_loadScreenShotActionPerformed

    private void formWindowClosing(java.awt.event.WindowEvent evt) {//GEN-FIRST:event_formWindowClosing
        exitEmulator();
    }//GEN-LAST:event_formWindowClosing

    private void microdrivesIF1MediaMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_microdrivesIF1MediaMenuActionPerformed
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        if (microdriveDialog == null)
            microdriveDialog = new MicrodriveDialog(spectrum.getInterface1());

        microdriveDialog.showDialog(this, bundle.getString("MICRODRIVES_DIALOG_TITLE"));
    }//GEN-LAST:event_microdrivesIF1MediaMenuActionPerformed

    private void tapeBrowserButtonStopActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_tapeBrowserButtonStopActionPerformed
        if (tape.isTapePlaying()) {
            emulatorService.tapes().stopTape();
            return;
        }

        if (tape.isTapeRecording()) {
            spectrum.stopRecording();
        }
    }//GEN-LAST:event_tapeBrowserButtonStopActionPerformed

    private void tapeBrowserButtonPlayActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_tapeBrowserButtonPlayActionPerformed
        if (tape.isTapeReady()) {
            playTapeMedia();
        }
    }//GEN-LAST:event_tapeBrowserButtonPlayActionPerformed

    private void tapeBrowserButtonEjectActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_tapeBrowserButtonEjectActionPerformed
        emulatorService.tapes().ejectTape();
    }//GEN-LAST:event_tapeBrowserButtonEjectActionPerformed

    private void reloadTapeMediaMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_reloadTapeMediaMenuActionPerformed
        if (currentFileTape != null && currentFileTape.exists() && tape.isTapeReady()) {
            File tmp = tape.getTapeFilename();
            tape.eject();
            tape.insert(tmp);
            if (settings.getTapeSettings().isAutoLoadTape()) {
                spectrum.autoLoadTape();
            }
        }
    }//GEN-LAST:event_reloadTapeMediaMenuActionPerformed

    private void memoryBrowserMachineMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_memoryBrowserMachineMenuActionPerformed
        ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
        if (memoryBrowserDialog == null)
            memoryBrowserDialog = new MemoryBrowserDialog(spectrum.getMemory());

        memoryBrowserDialog.showDialog(this, bundle.getString("MEMORY_BROWSER_DIALOG_TITLE"));
    }//GEN-LAST:event_memoryBrowserMachineMenuActionPerformed

    private void pokeMachineMenuActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_pokeMachineMenuActionPerformed
        SpinnerNumberModel snmAddress = (SpinnerNumberModel)addressSpinner.getModel();
        SpinnerNumberModel snmValue = (SpinnerNumberModel) valueSpinner.getModel();
        snmValue.setValue(spectrum.getMemory().readByte(snmAddress.getNumber().intValue()) & 0xff);
        pokeDialog.setVisible(true);
        pokeDialog.pack();
        pokeDialog.setLocationRelativeTo(jscr);
    }//GEN-LAST:event_pokeMachineMenuActionPerformed

    private void addressSpinnerStateChanged(javax.swing.event.ChangeEvent evt) {//GEN-FIRST:event_addressSpinnerStateChanged
        SpinnerNumberModel snmAddress = (SpinnerNumberModel)addressSpinner.getModel();
        SpinnerNumberModel snmValue = (SpinnerNumberModel) valueSpinner.getModel();
        snmValue.setValue(spectrum.getMemory().readByte(snmAddress.getNumber().intValue()) & 0xff);
        pokeButton.setEnabled(false);
    }//GEN-LAST:event_addressSpinnerStateChanged

    private void valueSpinnerStateChanged(javax.swing.event.ChangeEvent evt) {//GEN-FIRST:event_valueSpinnerStateChanged
        SpinnerNumberModel snmAddress = (SpinnerNumberModel)addressSpinner.getModel();
        SpinnerNumberModel snmValue = (SpinnerNumberModel) valueSpinner.getModel();
        int address = snmAddress.getNumber().intValue() & 0xffff;
        byte value = snmValue.getNumber().byteValue();
        pokeButton.setEnabled(value != spectrum.getMemory().readByte(address));
    }//GEN-LAST:event_valueSpinnerStateChanged

    private void pokeButtonActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_pokeButtonActionPerformed
        SpinnerNumberModel snmAddress = (SpinnerNumberModel)addressSpinner.getModel();
        SpinnerNumberModel snmValue = (SpinnerNumberModel) valueSpinner.getModel();
        int address = snmAddress.getNumber().intValue() & 0xffff;
        spectrum.getMemory().writeByte(address, snmValue.getNumber().byteValue());
        pokeButton.setEnabled(false);

        if (spectrum.getMemory().isScreenByte(address))
            spectrum.invalidateScreen(false);
    }//GEN-LAST:event_pokeButtonActionPerformed

    private void closePokeDialogButtonActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_closePokeDialogButtonActionPerformed
        pokeDialog.setVisible(false);
    }//GEN-LAST:event_closePokeDialogButtonActionPerformed

    private void loadMemorySnapshotActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_loadMemorySnapshotActionPerformed
        if (memorySnapshot == null)
            return;

        stopEmulation();
        spectrum.setSpectrumState(memorySnapshot);
        startEmulation();
    }//GEN-LAST:event_loadMemorySnapshotActionPerformed

    private void saveMemorySnapshotActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_saveMemorySnapshotActionPerformed
        memorySnapshot = spectrum.getSpectrumState();
        loadMemorySnapshot.setEnabled(true);
    }//GEN-LAST:event_saveMemorySnapshotActionPerformed

    private void loadBinaryFileActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_loadBinaryFileActionPerformed
        if (loadSaveMemoryDialog == null)
            loadSaveMemoryDialog = new LoadSaveMemoryDialog(spectrum.getMemory());

        stopEmulation();
        // The memory load runs inside LoadSaveMemoryDialog's own application-modal dialog: the file
        // read is driven by a button press within that blocking dialog, so it is inherently an EDT
        // interaction and cannot be offloaded without restructuring the dialog. This is a documented
        // exception to the "no file work on the EDT" rule.
        loadSaveMemoryDialog.showLoadDialog(this, null);
        // The display area may have been affected
        startEmulation();
    }//GEN-LAST:event_loadBinaryFileActionPerformed

    private void saveBinaryFileActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_saveBinaryFileActionPerformed
        if (loadSaveMemoryDialog == null)
            loadSaveMemoryDialog = new LoadSaveMemoryDialog(spectrum.getMemory());

        stopEmulation();
        // The memory save runs inside LoadSaveMemoryDialog's own application-modal dialog: the file
        // write is driven by a button press within that blocking dialog, so it is inherently an EDT
        // interaction and cannot be offloaded without restructuring the dialog. This is a documented
        // exception to the "no file work on the EDT" rule.
        loadSaveMemoryDialog.showSaveDialog(this);
        startEmulation();
    }//GEN-LAST:event_saveBinaryFileActionPerformed

    private void noneFilterActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_noneFilterActionPerformed
        jscr.setAnyFilter(false);
        scanlinesFilter.setEnabled(true);
        jscr.setScanlinesFilter(scanlinesFilter.isSelected());
        jscr.repaint();
    }//GEN-LAST:event_noneFilterActionPerformed

    private void palTvFilterActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_palTvFilterActionPerformed
        if (settings.getSpectrumSettings().isULAplus()) {
            noneFilter.setSelected(true);
            return;
        }
        jscr.setPalFilter(true);
        scanlinesFilter.setEnabled(true);
        jscr.setScanlinesFilter(scanlinesFilter.isSelected());
        jscr.repaint();
    }//GEN-LAST:event_palTvFilterActionPerformed

    private void rgbFilterActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_rgbFilterActionPerformed
        jscr.setRgbFilter(true);
        scanlinesFilter.setEnabled(false);
        jscr.repaint();
    }//GEN-LAST:event_rgbFilterActionPerformed

    private void scanlinesFilterActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_scanlinesFilterActionPerformed
        jscr.setScanlinesFilter(scanlinesFilter.isSelected());
        jscr.repaint();
    }//GEN-LAST:event_scanlinesFilterActionPerformed

    private void standardZoomActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_standardZoomActionPerformed
        jscr.setInterpolationMethod(RenderingHints.VALUE_INTERPOLATION_NEAREST_NEIGHBOR);
        jscr.repaint();
    }//GEN-LAST:event_standardZoomActionPerformed

    private void bilinearZoomActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_bilinearZoomActionPerformed
        jscr.setInterpolationMethod(RenderingHints.VALUE_INTERPOLATION_BILINEAR);
        jscr.repaint();
    }//GEN-LAST:event_bilinearZoomActionPerformed

    private void bicubicZoomActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_bicubicZoomActionPerformed
        jscr.setInterpolationMethod(RenderingHints.VALUE_INTERPOLATION_BICUBIC);
        jscr.repaint();
    }//GEN-LAST:event_bicubicZoomActionPerformed

    private void noBorderActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_noBorderActionPerformed
        if (jscr.getBorderMode() == 0) {
            return;
        }

        stopEmulation();
        spectrum.setBorderMode(0);
        jscr.setBorderMode(0);
        jscr.setTvImage(spectrum.getTvImage());
        pack();
        startEmulation();
    }//GEN-LAST:event_noBorderActionPerformed

    private void standardBorderActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_standardBorderActionPerformed
        if (jscr.getBorderMode() == 1) {
            return;
        }

        stopEmulation();
        spectrum.setBorderMode(1);
        jscr.setBorderMode(1);
        jscr.setTvImage(spectrum.getTvImage());
        pack();
        startEmulation();
    }//GEN-LAST:event_standardBorderActionPerformed

    private void hugeBorderActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_hugeBorderActionPerformed
        if (jscr.getBorderMode() == 3) {
            return;
        }

        stopEmulation();
        spectrum.setBorderMode(3);
        jscr.setBorderMode(3);
        jscr.setTvImage(spectrum.getTvImage());
        pack();
        startEmulation();
    }//GEN-LAST:event_hugeBorderActionPerformed

    private void fullBorderActionPerformed(java.awt.event.ActionEvent evt) {//GEN-FIRST:event_fullBorderActionPerformed
        if (jscr.getBorderMode() == 2) {
            return;
        }

        stopEmulation();
        spectrum.setBorderMode(2);
        jscr.setBorderMode(2);
        jscr.setTvImage(spectrum.getTvImage());
        pack();
        startEmulation();
    }//GEN-LAST:event_fullBorderActionPerformed

    private void tapeLabelMouseClicked(java.awt.event.MouseEvent evt) {//GEN-FIRST:event_tapeLabelMouseClicked
        if (evt.getClickCount() == 2 && !evt.isConsumed()) {
            evt.consume();
            tapeBrowserDialog.pack();
            tapeBrowserDialog.setLocationRelativeTo(jscr);
            tapeCatalog.doLayout();
            tapeBrowserDialog.setVisible(true);
            tapeBrowserDialog.repaint();
        }
    }//GEN-LAST:event_tapeLabelMouseClicked

    private void mdrvLabelMouseClicked(java.awt.event.MouseEvent evt) {//GEN-FIRST:event_mdrvLabelMouseClicked
        if (IF1MediaMenu.isEnabled() && evt.getClickCount() == 2 && !evt.isConsumed()) {
            evt.consume();
            ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
            if (microdriveDialog == null)
                microdriveDialog = new MicrodriveDialog(spectrum.getInterface1());

            microdriveDialog.showDialog(this, bundle.getString("MICRODRIVES_DIALOG_TITLE"));
        }
    }//GEN-LAST:event_mdrvLabelMouseClicked


    // Variables declaration - do not modify//GEN-BEGIN:variables
    private javax.swing.JMenu IF1MediaMenu;
    private javax.swing.JMenu IF2MediaMenu;
    private javax.swing.JMenuItem aboutHelpMenu;
    private javax.swing.JPanel addrValuePanel;
    private javax.swing.JSpinner addressSpinner;
    private javax.swing.JRadioButtonMenuItem bicubicZoom;
    private javax.swing.JRadioButtonMenuItem bilinearZoom;
    private javax.swing.ButtonGroup borderSizeButtonGroup;
    private javax.swing.JMenu borderSizeOptionMenu;
    private javax.swing.JMenuItem browserTapeMediaMenu;
    private javax.swing.JMenuItem clearTapeMediaMenu;
    private javax.swing.JButton closeKeyboardHelper;
    private javax.swing.JButton closePokeDialogButton;
    private javax.swing.JPanel closePokeDialogPanel;
    private javax.swing.JMenuItem createTapeMediaMenu;
    private javax.swing.JRadioButtonMenuItem cursorJoystick;
    private javax.swing.JCheckBoxMenuItem doubleSizeOption;
    private javax.swing.JToggleButton doubleSizeToggleButton;
    private javax.swing.JMenuItem ejectTapeMediaMenu;
    private javax.swing.JRadioButton embeddedRadioButton;
    private javax.swing.JMenuItem extractIF2RomMediaMenu;
    private javax.swing.JToggleButton fastEmulationToggleButton;
    private javax.swing.JMenu fileMenu;
    private javax.swing.Box.Filler filler1;
    private javax.swing.Box.Filler filler2;
    private javax.swing.Box.Filler filler3;
    private javax.swing.Box.Filler filler4;
    private javax.swing.Box.Filler filler5;
    private javax.swing.ButtonGroup filtersButtonGroup;
    private javax.swing.JMenu filtersOptionMenu;
    private javax.swing.JRadioButtonMenuItem fullBorder;
    private javax.swing.JRadioButtonMenuItem fullerJoystick;
    private javax.swing.JMenuItem hardResetMachineMenu;
    private javax.swing.JButton hardResetSpectrumButton;
    private javax.swing.ButtonGroup hardwareButtonGroup;
    private javax.swing.JMenu hardwareMachineMenu;
    private javax.swing.JMenu helpMenu;
    private javax.swing.JRadioButtonMenuItem hugeBorder;
    private javax.swing.JRadioButton ignoreRadioButton;
    private javax.swing.JMenuItem imageHelpMenu;
    private javax.swing.JMenuItem insertIF2RomMediaMenu;
    private javax.swing.JPanel jPanel2;
    private javax.swing.JPanel jPanel3;
    private javax.swing.JPanel jPanel4;
    private javax.swing.JScrollPane jScrollPane1;
    private javax.swing.JSeparator jSeparator1;
    private javax.swing.JSeparator jSeparator10;
    private javax.swing.JToolBar.Separator jSeparator11;
    private javax.swing.JToolBar.Separator jSeparator12;
    private javax.swing.JPopupMenu.Separator jSeparator13;
    private javax.swing.JPopupMenu.Separator jSeparator14;
    private javax.swing.JPopupMenu.Separator jSeparator15;
    private javax.swing.JPopupMenu.Separator jSeparator16;
    private javax.swing.JPopupMenu.Separator jSeparator17;
    private javax.swing.JPopupMenu.Separator jSeparator18;
    private javax.swing.JPopupMenu.Separator jSeparator19;
    private javax.swing.JSeparator jSeparator2;
    private javax.swing.JPopupMenu.Separator jSeparator20;
    private javax.swing.JPopupMenu.Separator jSeparator3;
    private javax.swing.JPopupMenu.Separator jSeparator4;
    private javax.swing.JPopupMenu.Separator jSeparator5;
    private javax.swing.JPopupMenu.Separator jSeparator6;
    private javax.swing.JPopupMenu.Separator jSeparator7;
    private javax.swing.JPopupMenu.Separator jSeparator8;
    private javax.swing.JPopupMenu.Separator jSeparator9;
    private javax.swing.ButtonGroup joystickButtonGroup;
    private javax.swing.JMenu joystickOptionMenu;
    private javax.swing.JRadioButtonMenuItem kempstonJoystick;
    private javax.swing.JDialog keyboardHelper;
    private javax.swing.JLabel keyboardImage;
    private javax.swing.JRadioButton linkedRadioButton;
    private javax.swing.JMenuItem loadBinaryFile;
    private javax.swing.JMenuItem loadMemorySnapshot;
    private javax.swing.JMenuItem loadScreenShot;
    private javax.swing.JMenu machineMenu;
    private javax.swing.JMenuBar mainMenuBar;
    private javax.swing.JLabel mdrvLabel;
    private javax.swing.JMenu mediaMenu;
    private javax.swing.JMenuItem memoryBrowserMachineMenu;
    private javax.swing.JMenuItem microdrivesIF1MediaMenu;
    private javax.swing.JLabel modelLabel;
    private javax.swing.JMenuItem nmiMachineMenu;
    private javax.swing.JRadioButtonMenuItem noBorder;
    private javax.swing.JRadioButtonMenuItem noneFilter;
    private javax.swing.JRadioButtonMenuItem noneJoystick;
    private javax.swing.JMenuItem openRemoteSnapshotMenuItem;
    private javax.swing.JMenuItem openSnapshot;
    private javax.swing.JButton openSnapshotButton;
    private javax.swing.JMenuItem openTapeMediaMenu;
    private javax.swing.JMenu optionsMenu;
    private javax.swing.JRadioButtonMenuItem palTvFilter;
    private javax.swing.JCheckBoxMenuItem pauseMachineMenu;
    private javax.swing.JToggleButton pauseToggleButton;
    private javax.swing.JMenuItem playTapeMediaMenu;
    private javax.swing.JLabel pokeAddress;
    private javax.swing.JButton pokeButton;
    private javax.swing.JDialog pokeDialog;
    private javax.swing.JMenuItem pokeMachineMenu;
    private javax.swing.JLabel pokeValue;
    private javax.swing.JMenuItem recentFileMenu0;
    private javax.swing.JMenuItem recentFileMenu1;
    private javax.swing.JMenuItem recentFileMenu2;
    private javax.swing.JMenuItem recentFileMenu3;
    private javax.swing.JMenuItem recentFileMenu4;
    private javax.swing.JMenu recentFilesMenu;
    private javax.swing.JMenuItem recordStartTapeMediaMenu;
    private javax.swing.JMenuItem recordStopTapeMediaMenu;
    private javax.swing.JMenuItem reloadTapeMediaMenu;
    private javax.swing.JMenuItem resetMachineMenu;
    private javax.swing.JButton resetSpectrumButton;
    private javax.swing.JMenuItem rewindTapeMediaMenu;
    private javax.swing.JRadioButtonMenuItem rgbFilter;
    private javax.swing.JMenuItem saveBinaryFile;
    private javax.swing.JMenuItem saveMemorySnapshot;
    private javax.swing.JMenuItem saveScreenShot;
    private javax.swing.JMenuItem saveSnapshot;
    private javax.swing.ButtonGroup saveSzxButtonGroup;
    private javax.swing.JPanel saveSzxChoosePanel;
    private javax.swing.JButton saveSzxCloseButton;
    private javax.swing.JDialog saveSzxTape;
    private javax.swing.JCheckBoxMenuItem scanlinesFilter;
    private javax.swing.JMenuItem settingsOptionsMenu;
    private javax.swing.JCheckBoxMenuItem silenceMachineMenu;
    private javax.swing.JToggleButton silenceSoundToggleButton;
    private javax.swing.JRadioButtonMenuItem sinclair1Joystick;
    private javax.swing.JRadioButtonMenuItem sinclair2Joystick;
    private javax.swing.JRadioButtonMenuItem spec128kHardware;
    private javax.swing.JRadioButtonMenuItem spec16kHardware;
    private javax.swing.JRadioButtonMenuItem spec48kHardware;
    private javax.swing.JRadioButtonMenuItem specPlus2AHardware;
    private javax.swing.JRadioButtonMenuItem specPlus2Hardware;
    private javax.swing.JRadioButtonMenuItem specPlus3Hardware;
    private javax.swing.JLabel speedLabel;
    private javax.swing.JRadioButtonMenuItem standardBorder;
    private javax.swing.JRadioButtonMenuItem standardZoom;
    private javax.swing.JPanel statusPanel;
    private javax.swing.JButton tapeBrowserButtonEject;
    private javax.swing.JButton tapeBrowserButtonPlay;
    private javax.swing.JButton tapeBrowserButtonRec;
    private javax.swing.JButton tapeBrowserButtonRew;
    private javax.swing.JButton tapeBrowserButtonStop;
    private javax.swing.JDialog tapeBrowserDialog;
    private javax.swing.JToolBar tapeBrowserToolbar;
    private javax.swing.JTable tapeCatalog;
    private javax.swing.JLabel tapeFilename;
    private javax.swing.JLabel tapeFilenameLabel;
    private javax.swing.JLabel tapeLabel;
    private javax.swing.JMenu tapeMediaMenu;
    private javax.swing.JLabel tapeMessageInfo;
    private javax.swing.JMenuItem thisIsTheEndMyFriend;
    private javax.swing.JToolBar toolbarMenu;
    private javax.swing.JSpinner valueSpinner;
    private javax.swing.ButtonGroup zoomMethodButtonGroup;
    private javax.swing.JMenu zoomMethodOptionMenu;
    // End of variables declaration//GEN-END:variables

    private class TapeChangedListener implements TapeStateListener {

        @Override
        public void stateChanged(final TapeState state) {
            // The deck is mutated from the GUI worker (and the emulation thread), so this listener
            // can fire off the EDT. Snapshot the file the event refers to on the firing thread — the
            // deck may advance (a load ejects and reinserts a tape) before the UI update runs — and
            // deliver every component update on the EDT.
            final File tapeFile = tape.getTapeFilename();
            runOnEdt(() -> updateTapeUi(state, tapeFile));
        }

        /** Applies the tape-state updates to the Swing components; must run on the EDT. */
        private void updateTapeUi(final TapeState state, final File tapeFile) {
            log.debug("JSpeccy::TapeChangedListener: state = {}", state);
            boolean canRec = false;
            switch (state) {
                case INSERT:
                    tapeLabel.setEnabled(true);
                    tapeLabel.setIcon(tapeStopped);
                    tapeLabel.setToolTipText(tapeFile.getName());
                    tapeFilename.setText(tapeFile.getName());
                    tapeBrowserButtonPlay.setEnabled(true);
                    tapeBrowserButtonStop.setEnabled(false);
                    tapeBrowserButtonRew.setEnabled(true);
                    tapeBrowserButtonEject.setEnabled(true);
                    playTapeMediaMenu.setEnabled(true);
                    recordStopTapeMediaMenu.setEnabled(false);
                    rewindTapeMediaMenu.setEnabled(true);
                    ejectTapeMediaMenu.setEnabled(true);
                    reloadTapeMediaMenu.setEnabled(true);
                    if (tapeFile.canWrite()
                            && !tapeFile.getName().toLowerCase().endsWith(".csw")) {
                        canRec = true;
                    }
                    clearTapeMediaMenu.setEnabled(canRec);
                    recordStartTapeMediaMenu.setEnabled(canRec);
                    tapeBrowserButtonRec.setEnabled(canRec);
                    tapeCatalog.scrollRectToVisible(tapeCatalog.getCellRect(0, 0, true));
                    break;
                case EJECT:
                    ResourceBundle bundle = ResourceBundle.getBundle("gui/Bundle"); // NOI18N
                    tapeFilename.setText(bundle.getString("JSpeccy.tapeFilename.text")); // NOI18N
                    tapeLabel.setEnabled(false);
                    tapeLabel.setToolTipText(null);
                    tapeBrowserButtonRec.setEnabled(false);
                    tapeBrowserButtonPlay.setEnabled(false);
                    tapeBrowserButtonStop.setEnabled(false);
                    tapeBrowserButtonRew.setEnabled(false);
                    tapeBrowserButtonEject.setEnabled(false);
                    playTapeMediaMenu.setEnabled(false);
                    recordStartTapeMediaMenu.setEnabled(false);
                    recordStopTapeMediaMenu.setEnabled(false);
                    clearTapeMediaMenu.setEnabled(false);
                    rewindTapeMediaMenu.setEnabled(false);
                    ejectTapeMediaMenu.setEnabled(false);
                    reloadTapeMediaMenu.setEnabled(false);
                    createTapeMediaMenu.setEnabled(true);
                    break;
                case STOP:
                    tapeLabel.setIcon(tapeStopped);
                    tapeBrowserButtonPlay.setEnabled(true);
                    tapeBrowserButtonStop.setEnabled(false);
                    tapeBrowserButtonRew.setEnabled(true);
                    tapeBrowserButtonEject.setEnabled(true);
                    playTapeMediaMenu.setEnabled(true);
                    recordStopTapeMediaMenu.setEnabled(false);
                    rewindTapeMediaMenu.setEnabled(true);
                    ejectTapeMediaMenu.setEnabled(true);
                    reloadTapeMediaMenu.setEnabled(true);
                    createTapeMediaMenu.setEnabled(true);
                    if (tapeFile.canWrite()
                            && !tapeFile.getName().toLowerCase().endsWith(".csw")) {
                        canRec = true;
                    }
                    clearTapeMediaMenu.setEnabled(canRec);
                    recordStartTapeMediaMenu.setEnabled(canRec);
                    tapeBrowserButtonRec.setEnabled(canRec);
                    pauseToggleButton.setEnabled(true);
                    pauseMachineMenu.setEnabled(true);
                    fastEmulationToggleButton.setEnabled(true);
                    break;
                case RECORD:
                    tapeLabel.setIcon(tapeRecording);
                    playTapeMediaMenu.setEnabled(false);
                    tapeBrowserButtonRec.setEnabled(false);
                    tapeBrowserButtonPlay.setEnabled(false);
                    tapeBrowserButtonStop.setEnabled(true);
                    tapeBrowserButtonRew.setEnabled(false);
                    tapeBrowserButtonEject.setEnabled(false);
                    recordStartTapeMediaMenu.setEnabled(false);
                    recordStopTapeMediaMenu.setEnabled(true);
                    clearTapeMediaMenu.setEnabled(false);
                    rewindTapeMediaMenu.setEnabled(false);
                    ejectTapeMediaMenu.setEnabled(false);
                    reloadTapeMediaMenu.setEnabled(false);
                    createTapeMediaMenu.setEnabled(false);
                    if (settings.getTapeSettings().isAccelerateLoading()) {
                        pauseToggleButton.setEnabled(false);
                        pauseMachineMenu.setEnabled(false);
                        fastEmulationToggleButton.setEnabled(false);
                    }
                    break;
                case PLAY:
                    tapeLabel.setIcon(tapePlaying);
                    tapeBrowserButtonRec.setEnabled(false);
                    tapeBrowserButtonPlay.setEnabled(false);
                    tapeBrowserButtonStop.setEnabled(true);
                    tapeBrowserButtonRew.setEnabled(false);
                    tapeBrowserButtonEject.setEnabled(false);
                    recordStartTapeMediaMenu.setEnabled(false);
                    recordStopTapeMediaMenu.setEnabled(false);
                    clearTapeMediaMenu.setEnabled(false);
                    rewindTapeMediaMenu.setEnabled(false);
                    ejectTapeMediaMenu.setEnabled(false);
                    reloadTapeMediaMenu.setEnabled(false);
                    createTapeMediaMenu.setEnabled(false);
                    if (settings.getTapeSettings().isAccelerateLoading()) {
                        pauseToggleButton.setEnabled(false);
                        pauseMachineMenu.setEnabled(false);
                        fastEmulationToggleButton.setEnabled(false);
                    }
                    break;
            }
        }
    }
}
