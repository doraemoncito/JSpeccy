package jspeccy;

import lombok.extern.slf4j.Slf4j;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.attribute.PosixFilePermissions;
import java.util.ArrayList;
import java.util.List;

/** Tracks live MCP processes, including servers enabled through environment variables. */
@Slf4j
final class McpServerRegistry {
    private static Path directory() throws IOException {
        Path dir = Path.of(System.getProperty("java.io.tmpdir"), "jspeccy-mcp-servers");
        Files.createDirectories(dir, PosixFilePermissions.asFileAttribute(
                PosixFilePermissions.fromString("rwx------")));
        if (Files.isSymbolicLink(dir)
                || !Files.getOwner(dir, LinkOption.NOFOLLOW_LINKS)
                .equals(Files.getOwner(Path.of(System.getProperty("user.home"))))
                || !Files.getPosixFilePermissions(dir, LinkOption.NOFOLLOW_LINKS)
                .equals(PosixFilePermissions.fromString("rwx------"))) {
            throw new IOException("MCP process registry has unsafe ownership or permissions: " + dir);
        }
        return dir;
    }

    static void register() {
        if (!System.getProperty("os.name", "").toLowerCase(java.util.Locale.ROOT).startsWith("mac")) {
            return;
        }
        try {
            ProcessHandle process = ProcessHandle.current();
            long start = process.info().startInstant().orElseThrow().toEpochMilli();
            Path file = directory().resolve(Long.toString(process.pid()));
            Files.writeString(file, start + "\n" + System.getProperty(McpProcessRestart.SCOPE_PROPERTY, "") + "\n");
            Runtime.getRuntime().addShutdownHook(new Thread(() -> {
                try {
                    Files.deleteIfExists(file);
                } catch (IOException e) {
                    log.warn("Could not remove MCP process registration", e);
                }
            }, "McpRegistryCleanup"));
        } catch (Exception e) {
            log.warn("Could not register MCP process for restart discovery", e);
        }
    }

    static List<ProcessHandle> peers(String user, String scope) {
        List<ProcessHandle> peers = new ArrayList<>();
        try (var files = Files.list(directory())) {
            for (Path file : files.toList()) {
                try {
                    long pid = Long.parseLong(file.getFileName().toString());
                    List<String> lines = Files.readAllLines(file);
                    if (lines.size() < 2 || !scope.equals(lines.get(1))) {
                        continue;
                    }
                    long start = Long.parseLong(lines.get(0));
                    ProcessHandle.of(pid).filter(ProcessHandle::isAlive)
                            .filter(process -> user.equals(process.info().user().orElse("")))
                            .filter(process -> process.info().startInstant()
                                    .map(instant -> instant.toEpochMilli() == start).orElse(false))
                            .ifPresent(peers::add);
                } catch (IOException | NumberFormatException ignored) {
                    // Ignore stale or partially written registrations.
                }
            }
        } catch (IOException | UnsupportedOperationException e) {
            log.warn("Could not read MCP process registry", e);
        }
        return peers;
    }

    private McpServerRegistry() {
    }
}
