package jspeccy;

import lombok.extern.slf4j.Slf4j;

import javax.imageio.ImageIO;
import java.awt.AWTError;
import java.awt.EventQueue;
import java.awt.GraphicsEnvironment;
import java.awt.MenuItem;
import java.awt.PopupMenu;
import java.awt.SystemTray;
import java.awt.TrayIcon;
import java.io.IOException;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;

/** Optional macOS menu-bar controls for the stdio server. */
@Slf4j
final class McpMenuBar implements AutoCloseable {
    private TrayIcon icon;
    private PopupMenu popup;
    private final McpToolUsage usage;
    private final McpMenuLabelFormatter formatter = new McpMenuLabelFormatter();
    private final List<MenuItem> toolItems = new ArrayList<>();
    private final AtomicBoolean refreshPending = new AtomicBoolean();

    private McpMenuBar(McpToolUsage usage) {
        this.usage = usage;
    }

    static McpMenuBar start(McpToolUsage usage, Runnable restart, Runnable quit) {
        McpMenuBar menu = new McpMenuBar(usage);
        if (!System.getProperty("os.name", "").toLowerCase(Locale.ROOT).startsWith("mac")
                || GraphicsEnvironment.isHeadless()) {
            return menu;
        }
        try {
            EventQueue.invokeAndWait(() -> menu.install(restart, quit));
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            log.warn("Interrupted while installing macOS menu bar icon", e);
        } catch (Exception | LinkageError | AWTError e) {
            log.warn("macOS menu bar is unavailable", e);
        }
        return menu;
    }

    private void install(Runnable restart, Runnable quit) {
        try {
            if (!SystemTray.isSupported()) {
                return;
            }
            var resource = McpMenuBar.class.getResource("/icons/JSpeccy48x48.png");
            if (resource == null) {
                throw new IOException("Missing menu bar icon");
            }
            PopupMenu popup = new PopupMenu();
            MenuItem session = new MenuItem("Session: " + sessionName());
            popup.add(session);
            for (String label : formatter.format(usage.snapshot())) {
                MenuItem item = new MenuItem(label);
                popup.add(item);
                toolItems.add(item);
            }
            popup.addSeparator();
            MenuItem restartItem = new MenuItem("Restart");
            restartItem.addActionListener(event -> restart.run());
            popup.add(restartItem);
            MenuItem quitItem = new MenuItem("Quit");
            quitItem.addActionListener(event -> quit.run());
            popup.add(quitItem);
            TrayIcon trayIcon = new TrayIcon(ImageIO.read(resource), "JSpeccy MCP", popup);
            trayIcon.setImageAutoSize(true);
            SystemTray.getSystemTray().add(trayIcon);
            icon = trayIcon;
            this.popup = popup;
            usage.onChange(this::scheduleRefresh);
            log.info("macOS MCP menu bar icon installed");
        } catch (Exception | LinkageError | AWTError e) {
            log.warn("Could not install macOS menu bar icon", e);
        }
    }

    private void scheduleRefresh() {
        if (refreshPending.compareAndSet(false, true)) {
            EventQueue.invokeLater(() -> {
                refreshPending.set(false);
                List<String> labels = formatter.format(usage.snapshot());
                while (toolItems.size() < labels.size()) {
                    MenuItem item = new MenuItem();
                    popup.insert(item, 1 + toolItems.size());
                    toolItems.add(item);
                }
                for (int i = 0; i < toolItems.size(); i++) {
                    toolItems.get(i).setLabel(labels.get(i));
                }
            });
        }
    }

    static String sessionName() {
        String configured = System.getenv("JSPECCY_MCP_SESSION_NAME");
        if (configured != null && !configured.isBlank()) {
            return configured.trim();
        }
        Path directory = Path.of(System.getProperty("user.dir", ".")).toAbsolutePath().normalize();
        Path name = directory.getFileName();
        return (name == null ? directory.toString() : name.toString()) + " ("
                + ProcessHandle.current().pid() + ")";
    }

    void restartFailed(String message) {
        EventQueue.invokeLater(() -> {
            if (icon != null) {
                icon.displayMessage("JSpeccy restart failed", message, TrayIcon.MessageType.ERROR);
            }
        });
    }

    @Override
    public void close() {
        usage.onChange(null);
        if (icon == null) {
            return;
        }
        try {
            EventQueue.invokeAndWait(() -> {
                SystemTray.getSystemTray().remove(icon);
                icon = null;
            });
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            log.warn("Interrupted while removing macOS menu bar icon", e);
        } catch (Exception | LinkageError | AWTError e) {
            log.warn("Could not remove macOS menu bar icon", e);
        }
    }
}
