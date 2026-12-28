package gui.remote;

import java.awt.Dimension;
import java.awt.Point;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;
import javax.swing.DefaultListModel;
import javax.swing.JList;
import javax.swing.JPanel;
import javax.swing.JTable;
import javax.swing.JViewport;
import javax.swing.SwingUtilities;
import javax.swing.table.DefaultTableModel;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class FileChooserViewRefresherTest {

    // A list insertion can reset its viewport; the previously visible rows should remain in view.
    @Test
    @DisplayName("Refresh preserves visible list position when files are added")
    void refresh_preservesVisibleListPositionWhenFilesAreAdded() throws Exception {

        AtomicReference<FileChooserViewRefresher> refresher = new AtomicReference<>();
        AtomicReference<JViewport> viewport = new AtomicReference<>();
        AtomicInteger restoredPosition = new AtomicInteger();

        SwingUtilities.invokeAndWait(() -> {
            DefaultListModel<String> model = new DefaultListModel<>();
            for (int index = 0; index < 50; index++) {
                model.addElement("Game " + index);
            }

            JList<String> gameList = new JList<>(model);
            gameList.setFixedCellHeight(20);
            gameList.setFixedCellWidth(200);
            gameList.setSize(new Dimension(200, 1_000));

            JViewport gameViewport = new JViewport();
            gameViewport.setSize(new Dimension(200, 100));
            gameViewport.setExtentSize(new Dimension(200, 100));
            gameViewport.setViewSize(new Dimension(200, 1_000));
            gameViewport.setView(gameList);
            gameViewport.setViewPosition(new Point(0, 200));

            JPanel chooserContents = new JPanel();
            chooserContents.add(gameViewport);
            refresher.set(new FileChooserViewRefresher(chooserContents, () -> {
                gameViewport.setViewPosition(new Point(0, 0));
                model.addElement("New game");
            }));
            viewport.set(gameViewport);
        });

        SwingUtilities.invokeAndWait(() -> refresher.get().refresh());
        SwingUtilities.invokeAndWait(() -> restoredPosition.set(viewport.get().getViewPosition().y));

        assertEquals(200, restoredPosition.get());
    }

    // Models the delayed empty/repopulated table state used by Aqua during a directory rescan.
    @Test
    @DisplayName("Refresh preserves visible table position when rows reload asynchronously")
    void refresh_preservesVisibleTablePositionWhenRowsReloadAsynchronously() throws Exception {

        AtomicReference<FileChooserViewRefresher> refresher = new AtomicReference<>();
        AtomicReference<JViewport> viewport = new AtomicReference<>();
        AtomicInteger restoredPosition = new AtomicInteger();
        CountDownLatch reloadFinished = new CountDownLatch(1);

        SwingUtilities.invokeAndWait(() -> {
            DefaultTableModel model = new DefaultTableModel(50, 1);
            JTable fileList = new JTable(model);
            JViewport fileViewport = new JViewport();
            fileViewport.setSize(new Dimension(200, 100));
            fileViewport.setExtentSize(new Dimension(200, 100));
            fileViewport.setView(fileList);
            fileViewport.setViewSize(new Dimension(200, 1_000));
            fileViewport.setViewPosition(new Point(0, 200));

            refresher.set(new FileChooserViewRefresher(fileViewport, () -> {
                model.setRowCount(0);
                fileViewport.setViewSize(new Dimension(200, 0));
                fileViewport.setViewPosition(new Point(0, 0));
                SwingUtilities.invokeLater(() -> SwingUtilities.invokeLater(() -> {
                    model.setRowCount(50);
                    fileViewport.setViewSize(new Dimension(200, 1_000));
                    fileViewport.setViewPosition(new Point(0, 0));
                    reloadFinished.countDown();
                }));
            }));
            viewport.set(fileViewport);
        });

        SwingUtilities.invokeAndWait(() -> {
            refresher.get().refresh();
            refresher.get().refresh();
        });
        assertTrue(reloadFinished.await(5, TimeUnit.SECONDS));
        SwingUtilities.invokeAndWait(() -> restoredPosition.set(viewport.get().getViewPosition().y));

        assertEquals(200, restoredPosition.get());
    }
}