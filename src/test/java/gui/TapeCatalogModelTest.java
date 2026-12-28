package gui;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.concurrent.atomic.AtomicReference;

import javax.swing.event.TableModelEvent;
import javax.swing.table.AbstractTableModel;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;

/**
 * Verifies that {@link TapeCatalogModel} delegates all cell/shape reads to the deck's own table
 * model, shields the EDT from a half-updated deck read, and re-fires table changes to its own
 * listeners. Runs headlessly: {@code TableModel} and its events need no display.
 */
class TapeCatalogModelTest {

    /** Simple configurable source model used to drive the wrapper's delegation. */
    private static final class FakeSource extends AbstractTableModel {
        private int rows = 2;
        private final int columns = 3;
        private boolean throwOnGetValue;

        @Override
        public int getRowCount() {
            return rows;
        }

        @Override
        public int getColumnCount() {
            return columns;
        }

        @Override
        public Object getValueAt(int row, int col) {
            if (throwOnGetValue) {
                throw new ArrayIndexOutOfBoundsException(row);
            }
            return row + ":" + col;
        }

        @Override
        public String getColumnName(int col) {
            return "col" + col;
        }
    }

    @Test
    @DisplayName("Delegates shape and cell reads to source")
    void delegatesShapeAndCellReadsToSource() {
        TapeCatalogModel model = new TapeCatalogModel(new FakeSource());

        assertEquals(2, model.getRowCount());
        assertEquals(3, model.getColumnCount());
        assertEquals("1:2", model.getValueAt(1, 2));
        assertEquals("col1", model.getColumnName(1));
    }

    @Test
    @DisplayName("Reflects source shape changes")
    void reflectsSourceShapeChanges() {
        FakeSource source = new FakeSource();
        TapeCatalogModel model = new TapeCatalogModel(source);

        source.rows = 5;
        assertEquals(5, model.getRowCount(), "the wrapper reads the deck's live row count");
    }

    @Test
    @DisplayName("Get value at swallows source failure and returns empty cell")
    void getValueAtSwallowsSourceFailureAndReturnsEmptyCell() {
        FakeSource source = new FakeSource();
        source.throwOnGetValue = true;
        TapeCatalogModel model = new TapeCatalogModel(source);

        assertEquals("", model.getValueAt(0, 0),
                "a half-updated deck read must not crash the EDT");
    }

    @Test
    @DisplayName("Fire data changed notifies table model listeners")
    void fireDataChangedNotifiesTableModelListeners() {
        TapeCatalogModel model = new TapeCatalogModel(new FakeSource());
        AtomicReference<TableModelEvent> received = new AtomicReference<>();
        model.addTableModelListener(received::set);

        model.fireDataChanged();

        assertNotNull(received.get(), "fireDataChanged should notify registered listeners");
    }

    @Test
    @DisplayName("Null source is rejected")
    void nullSourceIsRejected() {
        assertThrows(NullPointerException.class, () -> new TapeCatalogModel(null));
    }
}
