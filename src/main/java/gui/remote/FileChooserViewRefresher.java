package gui.remote;

import javax.swing.JList;
import javax.swing.JTable;
import javax.swing.JViewport;
import javax.swing.ListModel;
import javax.swing.SwingUtilities;
import javax.swing.event.ListDataEvent;
import javax.swing.event.ListDataListener;
import javax.swing.table.TableModel;
import java.awt.Component;
import java.awt.Container;
import java.awt.Point;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.Map;
import java.util.Objects;
import java.util.Set;

/**
 * Preserves chooser scroll positions across refreshes that temporarily clear and repopulate list or table models.
 * This is needed because some platform file choosers reload their views asynchronously after a rescan.
 */
public final class FileChooserViewRefresher {

    private final Container container;
    private final Runnable refreshAction;
    // Track model instances by identity so each live chooser model receives only one listener.
    private final Set<ListModel<?>> observedModels = Collections.newSetFromMap(new IdentityHashMap<>());
    private final Set<TableModel> observedTableModels = Collections.newSetFromMap(new IdentityHashMap<>());
    // Model events can arrive after the refresh call; keep the positions visible to their deferred callbacks.
    private volatile Map<JViewport, Point> viewportPositions = Map.of();
    // Retain a non-origin position while an asynchronous reload leaves the viewport temporarily empty.
    private boolean restorationPending;

    public FileChooserViewRefresher(final Container container, final Runnable refreshAction) {

        this.container = Objects.requireNonNull(container);
        this.refreshAction = Objects.requireNonNull(refreshAction);
    }

    public void refresh() {

        IdentityHashMap<JViewport, Point> positions = new IdentityHashMap<>();
        observeComponents(container, positions);
        // A second refresh may happen before Aqua repopulates the view; carry forward the original position.
        if (restorationPending) {
            viewportPositions.forEach((viewport, position) -> {
                Point currentPosition = positions.get(viewport);
                if (currentPosition != null && isAtOrigin(currentPosition) && !isAtOrigin(position)) {
                    positions.put(viewport, position);
                }
            });
        }
        viewportPositions = positions;
        restorationPending = positions.values().stream().anyMatch(position -> !isAtOrigin(position));
        refreshAction.run();
        SwingUtilities.invokeLater(this::restorePositionIfReset);
    }

    private void observeComponents(final Component component, final Map<JViewport, Point> positions) {

        if (component instanceof JViewport viewport) {
            positions.put(viewport, new Point(viewport.getViewPosition()));
        }

        if (component instanceof JList<?> list) {
            // JList updates can reset the viewport when newly loaded files are inserted.
            ListModel<?> model = list.getModel();
            if (observedModels.add(model)) {
                model.addListDataListener(new ListDataListener() {
                    @Override
                    public void intervalAdded(final ListDataEvent event) {
                        scheduleRestore();
                    }

                    @Override
                    public void intervalRemoved(final ListDataEvent event) {
                        scheduleRestore();
                    }

                    @Override
                    public void contentsChanged(final ListDataEvent event) {
                        scheduleRestore();
                    }
                });
            }
        }

        if (component instanceof JTable table) {
            // Aqua's file browser uses a table model and can clear all rows before loading them again.
            TableModel model = table.getModel();
            if (observedTableModels.add(model)) {
                model.addTableModelListener(event -> scheduleRestore());
            }
        }

        if (component instanceof Container childContainer) {
            for (Component child : childContainer.getComponents()) {
                observeComponents(child, positions);
            }
        }
    }

    private void scheduleRestore() {

        SwingUtilities.invokeLater(this::restorePositionIfReset);
    }

    private void restorePositionIfReset() {

        boolean pending = false;
        for (Map.Entry<JViewport, Point> entry : viewportPositions.entrySet()) {
            JViewport viewport = entry.getKey();
            Point position = entry.getValue();
            Point currentPosition = viewport.getViewPosition();
            if (isAtOrigin(currentPosition) && !isAtOrigin(position)) {
                viewport.setViewPosition(position);
            }
            // If the view is still empty, keep the saved point for the next model/refresh notification.
            if (isAtOrigin(viewport.getViewPosition()) && !isAtOrigin(position)) {
                pending = true;
            }
        }
        restorationPending = pending;
    }

    private boolean isAtOrigin(final Point position) {

        return position.x == 0 && position.y == 0;
    }
}