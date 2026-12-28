package gui;

import java.util.Objects;

import javax.swing.table.AbstractTableModel;
import javax.swing.table.TableModel;

/**
 * Table model shown by the tape catalog that decouples the {@code JTable} from the deck's own
 * model events.
 *
 * <p>{@code utilities.Tape} owns an internal {@code TableModel} and fires {@code
 * fireTableDataChanged()} on it synchronously from whichever thread mutates the deck — the GUI
 * worker (tape/snapshot loads) or the emulation thread. When that happens off the EDT the
 * {@code JTable} would be mutated off the EDT, violating Swing's single-thread rule.
 *
 * <p>This wrapper is the model installed on the catalog. It reads cell data through to the deck's
 * model, but it never receives the deck's events directly: {@code JSpeccy} registers a
 * {@code TableModelListener} on the deck's model that re-fires {@link #fireDataChanged()} on the
 * EDT, so the table is only ever updated from the Event Dispatch Thread.
 */
final class TapeCatalogModel extends AbstractTableModel {

    private final TableModel source;

    /**
     * @param source the deck's own table model, used for all cell reads
     */
    TapeCatalogModel(TableModel source) {
        this.source = Objects.requireNonNull(source, "source");
    }

    @Override
    public int getRowCount() {
        return source.getRowCount();
    }

    @Override
    public int getColumnCount() {
        return source.getColumnCount();
    }

    @Override
    public Object getValueAt(int row, int col) {
        try {
            return source.getValueAt(row, col);
        } catch (RuntimeException e) {
            // The deck can be mutated by the GUI worker between this paint and the EDT delivery of
            // the table-refresh event, so a row may briefly index into half-updated block data.
            // Render an empty cell for that transient frame instead of crashing the EDT; the next
            // fireDataChanged() repaints the correct content.
            return "";
        }
    }

    @Override
    public String getColumnName(int col) {
        return source.getColumnName(col);
    }

    /**
     * Re-fires a whole-table refresh on the model installed on the catalog. Invoked on the EDT by
     * the deck-model forwarder registered in {@code JSpeccy.initEmulator()}.
     */
    void fireDataChanged() {
        fireTableDataChanged();
    }
}
