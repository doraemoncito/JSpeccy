package jspeccy;

import java.io.IOException;
import java.nio.channels.FileChannel;
import java.nio.channels.FileLock;
import java.nio.channels.OverlappingFileLockException;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;

/** Holds the per-user server lock until the MCP server stops. */
final class McpServerLock implements AutoCloseable {
    private final FileChannel channel;
    private final FileLock lock;

    private McpServerLock(FileChannel channel, FileLock lock) {
        this.channel = channel;
        this.lock = lock;
    }

    static McpServerLock acquire() throws IOException {
        Path file = Path.of(System.getProperty("user.home"), ".jspeccy-mcp.lock");
        FileChannel channel = FileChannel.open(file, StandardOpenOption.CREATE, StandardOpenOption.WRITE);
        try {
            FileLock lock = channel.tryLock();
            if (lock != null) {
                return new McpServerLock(channel, lock);
            }
        } catch (OverlappingFileLockException ignored) {
            // Another server in this JVM already owns the lock.
        } catch (IOException | RuntimeException e) {
            channel.close();
            throw e;
        }
        channel.close();
        return null;
    }

    @Override
    public void close() throws IOException {
        try {
            lock.release();
        } finally {
            channel.close();
        }
    }
}
