package jspeccy;

import org.junit.jupiter.api.Assumptions;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.condition.EnabledOnOs;
import org.junit.jupiter.api.condition.OS;

import java.awt.EventQueue;
import java.awt.GraphicsEnvironment;
import java.awt.SystemTray;
import java.awt.TrayIcon;
import java.awt.event.ActionEvent;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class McpMenuBarTest {
    @Test
    void toolLabelsShowEachShareAndCount() {
        McpToolUsage usage = new McpToolUsage();
        usage.register("load_rom");
        usage.register("get_cpu_state");
        var formatter = new McpMenuLabelFormatter(text -> text.codePoints()
                .mapToDouble(c -> c == 'i' ? 1 : c == 'W' ? 3 : 2).sum());
        List<String> empty = formatter.format(usage.snapshot());
        assertTrue(empty.get(0).startsWith("Load ROM"));
        assertTrue(empty.get(1).startsWith("Get CPU State"));
        assertTrue(empty.stream().allMatch(label -> label.endsWith("[▫▫▫▫▫▫▫▫▫▫] 0%  0")));

        usage.record("get_cpu_state");
        usage.record("get_cpu_state");
        usage.record("load_rom");
        List<String> updated = formatter.format(usage.snapshot());
        assertTrue(updated.get(0).endsWith("[▪▪▪▫▫▫▫▫▫▫] 33%  1"));
        assertTrue(updated.get(1).endsWith("[▪▪▪▪▪▪▪▫▫▫] 67%  2"));
        assertEquals(empty.get(0).indexOf('['), updated.get(0).indexOf('['));
        assertEquals(Map.of("get_cpu_state", 2L, "load_rom", 1L), usage.snapshot());
    }

    @Test
    @EnabledOnOs(OS.MAC)
    void menuDisplaysSessionAndDispatchesActions() throws Exception {
        Assumptions.assumeFalse(GraphicsEnvironment.isHeadless());
        Assumptions.assumeTrue(SystemTray.isSupported());
        TrayIcon[] before = SystemTray.getSystemTray().getTrayIcons();
        AtomicInteger restarted = new AtomicInteger();
        AtomicInteger quit = new AtomicInteger();
        McpToolUsage usage = new McpToolUsage();
        usage.register("get_status");
        usage.register("read_memory");
        McpMenuBar menu = McpMenuBar.start(usage, restarted::incrementAndGet, quit::incrementAndGet);
        TrayIcon[] added = Arrays.stream(SystemTray.getSystemTray().getTrayIcons())
                .filter(icon -> Arrays.stream(before).noneMatch(old -> old == icon))
                .toArray(TrayIcon[]::new);
        try {
            assertEquals(1, added.length);
            EventQueue.invokeAndWait(() -> {
                var popup = added[0].getPopupMenu();
                assertEquals("Session: " + McpMenuBar.sessionName(), popup.getItem(0).getLabel());
                assertTrue(popup.getItem(0).isEnabled());
                assertEquals(0, popup.getItem(0).getActionListeners().length);
                assertTrue(popup.getItem(1).getLabel().startsWith("Get Status"));
                assertTrue(popup.getItem(2).getLabel().startsWith("Read Memory"));
                assertTrue(popup.getItem(1).getLabel().endsWith("[▫▫▫▫▫▫▫▫▫▫] 0%  0"));
                assertTrue(popup.getItem(2).getLabel().endsWith("[▫▫▫▫▫▫▫▫▫▫] 0%  0"));
                assertTrue(popup.getItem(1).isEnabled());
                assertEquals(0, popup.getItem(1).getActionListeners().length);
                assertEquals("-", popup.getItem(3).getLabel());
                assertEquals("Restart", popup.getItem(4).getLabel());
                assertEquals("Quit", popup.getItem(5).getLabel());
                for (int i = 4; i <= 5; i++) {
                    var item = popup.getItem(i);
                    for (var listener : item.getActionListeners()) {
                        listener.actionPerformed(new ActionEvent(item, ActionEvent.ACTION_PERFORMED, item.getLabel()));
                    }
                }
            });
            usage.record("get_status");
            usage.record("read_memory");
            usage.record("get_status");
            EventQueue.invokeAndWait(() -> {
                var popup = added[0].getPopupMenu();
                assertTrue(popup.getItem(1).getLabel().endsWith("[▪▪▪▪▪▪▪▫▫▫] 67%  2"));
                assertTrue(popup.getItem(2).getLabel().endsWith("[▪▪▪▫▫▫▫▫▫▫] 33%  1"));
            });
            usage.register("open_emulator");
            EventQueue.invokeAndWait(() -> {
                var popup = added[0].getPopupMenu();
                assertTrue(popup.getItem(2).getLabel().startsWith("Read Memory"));
                assertTrue(popup.getItem(3).getLabel().startsWith("Open Emulator"));
                assertTrue(popup.getItem(3).getLabel().endsWith("[▫▫▫▫▫▫▫▫▫▫] 0%  0"));
                assertTrue(popup.getItem(3).isEnabled());
                assertEquals(0, popup.getItem(3).getActionListeners().length);
                assertEquals("-", popup.getItem(4).getLabel());
                assertEquals("Restart", popup.getItem(5).getLabel());
            });
            assertEquals(1, restarted.get());
            assertEquals(1, quit.get());
        } finally {
            menu.close();
        }
        assertTrue(Arrays.stream(SystemTray.getSystemTray().getTrayIcons()).noneMatch(icon -> icon == added[0]));
    }

    @Test
    @EnabledOnOs(OS.MAC)
    void barsAlignInNativeMenuFont() {
        Assumptions.assumeFalse(GraphicsEnvironment.isHeadless());
        var width = new McpMenuLabelFormatter.MacMenuWidth();
        var formatter = new McpMenuLabelFormatter(width);
        Map<String, Long> counts = new java.util.LinkedHashMap<>();
        counts.put("write_memory", 1L);
        counts.put("get_cpu_state", 2L);
        counts.put("advance_frames", 3L);
        counts.put("invoke_subroutine", 4L);
        List<String> labels = formatter.format(counts);
        assertTrue(labels.get(0).startsWith("Write Memory"));
        assertTrue(labels.get(1).startsWith("Get CPU State"));
        assertTrue(labels.get(2).startsWith("Advance Frames"));
        assertTrue(labels.get(3).startsWith("Invoke Subroutine"));
        double[] positions = labels.stream().mapToDouble(label ->
                width.applyAsDouble(label.substring(0, label.indexOf('[') + 1))).toArray();
        assertTrue(Arrays.stream(positions).max().orElseThrow()
                - Arrays.stream(positions).min().orElseThrow() < 0.8, Arrays.toString(positions));
        double[] barWidths = labels.stream().mapToDouble(label ->
                width.applyAsDouble(label.substring(label.indexOf('['), label.indexOf(']') + 1))).toArray();
        assertTrue(Arrays.stream(barWidths).max().orElseThrow()
                - Arrays.stream(barWidths).min().orElseThrow() < 0.8, Arrays.toString(barWidths));
    }
}
