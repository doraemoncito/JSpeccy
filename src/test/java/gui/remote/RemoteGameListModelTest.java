package gui.remote;

import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;
import javax.swing.JList;
import javax.swing.SwingUtilities;
import javax.swing.event.ListDataEvent;
import javax.swing.event.ListDataListener;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertSame;

/** Checks that appending remote catalogue pages leaves existing list selection intact. */
class RemoteGameListModelTest {

    /** Ensures duplicate paths are ignored and page delivery does not remove a selected earlier entry. */
    @Test
    @DisplayName("Add files appends without clearing selection or existing rows")
    void addFiles_appendsWithoutClearingSelectionOrExistingRows() throws Exception {

        RemoteRestFile firstGame = game("/pub/first.tap", "First game");
        RemoteRestFile duplicateGame = game("/pub/first.tap", "First game duplicate");
        RemoteRestFile secondGame = game("/pub/second.tap", "Second game");
        AtomicInteger removedEvents = new AtomicInteger();
        AtomicInteger addedEvents = new AtomicInteger();
        AtomicReference<RemoteRestFile> selectedGame = new AtomicReference<>();
        AtomicInteger rowCount = new AtomicInteger();

        SwingUtilities.invokeAndWait(() -> {
            RemoteGameListModel model = new RemoteGameListModel();
            model.addFiles(List.of(firstGame));
            JList<RemoteRestFile> list = new JList<>(model);
            list.setSelectedIndex(0);
            model.addListDataListener(new ListDataListener() {
                /** Counts new-row events to ensure the page is delivered as an append. */
                @Override
                public void intervalAdded(final ListDataEvent event) {
                    addedEvents.incrementAndGet();
                }

                /** Counts removals so a refresh that clears the selected rows is detectable. */
                @Override
                public void intervalRemoved(final ListDataEvent event) {
                    removedEvents.incrementAndGet();
                }

                /** Ignores in-place content changes because this regression covers append-only updates. */
                @Override
                public void contentsChanged(final ListDataEvent event) {
                }
            });

            model.addFiles(List.of(duplicateGame, secondGame));
            selectedGame.set(list.getSelectedValue());
            rowCount.set(model.getSize());
        });

        assertSame(firstGame, selectedGame.get());
        assertEquals(2, rowCount.get());
        assertEquals(0, removedEvents.get());
        assertEquals(1, addedEvents.get());
    }

    /** Creates a lightweight remote file fixture with a stable path and description. */
    private RemoteRestFile game(final String path, final String description) {

        return new RemoteRestFile(path, description, null, false, "Tape (TAP)", null);
    }
}