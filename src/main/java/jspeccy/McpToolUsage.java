package jspeccy;

import java.util.LinkedHashMap;
import java.util.Map;

/** Counts tool handler invocations for the current server process. */
final class McpToolUsage {
    private final Map<String, Long> counts = new LinkedHashMap<>();
    private Runnable onChange;

    synchronized void register(String name) {
        if (counts.putIfAbsent(name, 0L) == null && onChange != null) {
            onChange.run();
        }
    }

    synchronized void record(String name) {
        counts.computeIfPresent(name, (key, count) -> count + 1);
        if (onChange != null) {
            onChange.run();
        }
    }

    synchronized Map<String, Long> snapshot() {
        return new LinkedHashMap<>(counts);
    }

    synchronized void onChange(Runnable listener) {
        onChange = listener;
        if (listener != null) {
            listener.run();
        }
    }
}
