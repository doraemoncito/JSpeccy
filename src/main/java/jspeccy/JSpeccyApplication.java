package jspeccy;

import java.util.Arrays;
import java.util.Locale;
import java.io.IOException;
import java.util.concurrent.TimeUnit;

import org.springframework.boot.Banner;
import org.springframework.boot.WebApplicationType;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Import;

@SpringBootApplication
@EnableConfigurationProperties
@Configuration
@Import({JSpeccyApplicationConfiguration.class})
public class JSpeccyApplication {
    static final String MCP_SINGLETON_PROPERTY = "jspeccy.mcp.singleton";
    private static final long MCP_HANDOVER_TIMEOUT_NANOS = TimeUnit.SECONDS.toNanos(5);
    private static final long MCP_HANDOVER_POLL_MILLIS = 100;

    /** Starts either the GUI application or the MCP server based on the selected profile. */
    public static void main(String[] args) {

        boolean mcpMode = isMcpProfileActive(args);
        boolean macMcp = mcpMode && System.getProperty("os.name", "")
                .toLowerCase(Locale.ROOT).startsWith("mac");
        boolean headlessMode = mcpMode;

        if (mcpMode) {
            if (System.getProperty("java.awt.headless") == null) {
                System.setProperty("java.awt.headless", Boolean.toString(headlessMode));
            }
            if (System.getProperty("logging.config") == null
                    && System.getenv("LOGGING_CONFIG") == null) {
                System.setProperty("logging.config", "classpath:logback-mcp.xml");
            }
        }

        McpServerLock serverLock = null;
        if (mcpMode && Boolean.getBoolean(MCP_SINGLETON_PROPERTY)) {
            try {
                serverLock = acquireMcpServerLock(macMcp);
                if (serverLock == null) {
                    System.err.println("Another JSpeccy MCP server is already running.");
                    System.exit(1);
                    return;
                }
            } catch (IOException e) {
                System.err.println("Cannot acquire the JSpeccy MCP server lock: " + e.getMessage());
                System.exit(1);
                return;
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                System.err.println("Interrupted while waiting for the JSpeccy MCP server lock.");
                System.exit(1);
                return;
            }
        }
        try {
            SpringApplicationBuilder builder = new SpringApplicationBuilder(JSpeccyApplication.class)
                    .web(WebApplicationType.NONE)
                    .headless(Boolean.parseBoolean(System.getProperty("java.awt.headless",
                            Boolean.toString(headlessMode))));
            if (mcpMode) {
                builder.profiles("mcp");
                builder.bannerMode(Banner.Mode.OFF);
            }

            // Conditionally add MCP configuration via reflection to avoid compile-time dependency
            if (mcpMode) {
                addMcpConfig(builder);
            }

            if (mcpMode) {
                try (var context = builder.run(args)) {
                    // Closing the context before releasing the lock completes server shutdown.
                }
            } else {
                builder.run(args);
            }
        } finally {
            if (serverLock != null) {
                try {
                    serverLock.close();
                } catch (IOException e) {
                    System.err.println("Cannot release the JSpeccy MCP server lock: " + e.getMessage());
                }
            }
        }
    }

    private static McpServerLock acquireMcpServerLock(boolean macMcp) throws IOException, InterruptedException {
        long start = System.nanoTime();
        McpServerLock lock = null;
        boolean acquired = false;
        try {
            do {
                if (lock == null) {
                    lock = McpServerLock.acquire();
                }
                if (lock != null && (!macMcp || !hasRegisteredMcpPeer())) {
                    acquired = true;
                    return lock;
                }
                long remaining = MCP_HANDOVER_TIMEOUT_NANOS - (System.nanoTime() - start);
                if (remaining <= 0) {
                    return null;
                }
                TimeUnit.NANOSECONDS.sleep(Math.min(remaining,
                        TimeUnit.MILLISECONDS.toNanos(MCP_HANDOVER_POLL_MILLIS)));
            } while (true);
        } finally {
            if (!acquired && lock != null) {
                lock.close();
            }
        }
    }

    private static boolean hasRegisteredMcpPeer() {
        long currentPid = ProcessHandle.current().pid();
        String user = ProcessHandle.current().info().user().orElse("");
        String scope = System.getProperty(McpProcessRestart.SCOPE_PROPERTY, "");
        return McpServerRegistry.peers(user, scope).stream().anyMatch(peer -> peer.pid() != currentPid);
    }

    /**
     * Uses reflection to add MCP configuration.
     * Only called when MCP profile is active, so MCP classes are guaranteed to be on the classpath.
     */
    private static void addMcpConfig(SpringApplicationBuilder builder) {
        try {
            Class<?> mcpConfigClass = Class.forName("mcp.JSpeccyMcpConfiguration");
            builder.sources(JSpeccyApplication.class, mcpConfigClass);
        } catch (ClassNotFoundException e) {
            System.err.println("Warning: MCP configuration class not found. MCP mode will not work.");
        }
    }

    /**
     * Checks command-line arguments, the JVM property, and the environment for the MCP profile.
     *
     * @param args command-line arguments passed to Spring Boot
     * @return whether the MCP profile was selected
     */
    static boolean isMcpProfileActive(String[] args) {
        if (containsMcpProfile(args)) return true;
        String active = System.getProperty("spring.profiles.active");
        if (active == null || active.isBlank()) {
            active = System.getenv().getOrDefault("SPRING_PROFILES_ACTIVE", "");
        }
        return Arrays.stream(active.split(",")).anyMatch("mcp"::equals);
    }

    /** Recognizes both MCP shorthand arguments and Spring's profile argument forms. */
    private static boolean containsMcpProfile(String[] args) {
        for (int i = 0; i < args.length; i++) {
            if ("mcp".equals(args[i]) || "--mcp".equals(args[i])) {
                return true;
            }
            if ("--spring.profiles.active".equals(args[i]) && i + 1 < args.length) {
                if (Arrays.stream(args[i + 1].split(",")).anyMatch("mcp"::equals)) {
                    return true;
                }
            }
            if (args[i].startsWith("--spring.profiles.active=")) {
                String value = args[i].substring("--spring.profiles.active=".length());
                if (Arrays.stream(value.split(",")).anyMatch("mcp"::equals)) {
                    return true;
                }
            }
        }
        return false;
    }

}
