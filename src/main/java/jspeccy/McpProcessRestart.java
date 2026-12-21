package jspeccy;

import com.sun.jna.Library;
import com.sun.jna.Native;
import lombok.extern.slf4j.Slf4j;

import java.nio.file.Files;
import java.nio.file.InvalidPathException;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.TimeUnit;
import java.util.jar.JarFile;

/** Replaces this process while retaining its PID and stdio connection. */
@Slf4j
final class McpProcessRestart {
    static final String PROPERTY = "jspeccy.mcp.restartProtocol";
    static final String SCOPE_PROPERTY = "jspeccy.mcp.restart.scope";
    private static LibSystem system;

    interface LibSystem extends Library {
        int execv(String path, String[] argv);
    }

    static void prepare() {
        try {
            system = Native.load("System", LibSystem.class);
            // Resolve JNA's argument conversion while the original application JAR is intact.
            system.execv("/", new String[]{"/"});
        } catch (Exception | LinkageError e) {
            log.error("Could not prepare MCP server restart", e);
        }
    }

    static String restart(String protocolVersion) {
        try {
            if (system == null) {
                prepare();
            }
            if (system == null) {
                return "Native restart is unavailable.";
            }
            ProcessHandle.Info info = ProcessHandle.current().info();
            String command = info.command().orElseThrow();
            String[] original = info.arguments().orElseThrow();
            String problem = launchProblem(original);
            if (problem != null) {
                log.error("Could not restart MCP server: {}", problem);
                return problem;
            }
            problem = stopOtherServers();
            if (problem != null) {
                log.error("Could not restart MCP server: {}", problem);
                return problem;
            }
            List<String> arguments = new ArrayList<>();
            arguments.add(command);
            if (protocolVersion != null && protocolVersion.matches("[0-9-]{1,32}")) {
                arguments.add("-D" + PROPERTY + "=" + protocolVersion);
            }
            for (String argument : original) {
                if (!argument.startsWith("-D" + PROPERTY + "=")) {
                    arguments.add(argument);
                }
            }
            int result = system.execv(command, arguments.toArray(String[]::new));
            String problemMessage = "execv returned " + result + " (errno " + Native.getLastError() + ").";
            log.error("Could not restart MCP server: {}", problemMessage);
            return problemMessage;
        } catch (Exception | LinkageError e) {
            log.error("Could not restart MCP server", e);
            return "Could not restart the server; see the server log.";
        }
    }

    private static String stopOtherServers() {
        ProcessHandle current = ProcessHandle.current();
        String user = current.info().user().orElse("");
        String scope = System.getProperty(SCOPE_PROPERTY, "");
        List<ProcessHandle> peers = new ArrayList<>(McpServerRegistry.peers(user, scope));
        ProcessHandle.allProcesses()
                .filter(process -> process.pid() != current.pid())
                .filter(process -> !user.isEmpty() && user.equals(process.info().user().orElse("")))
                .filter(process -> isServer(process.info().arguments().orElse(new String[0]), scope))
                .filter(process -> !peers.contains(process))
                .forEach(peers::add);
        peers.removeIf(process -> process.pid() == current.pid());
        for (ProcessHandle peer : peers) {
            if (peer.isAlive() && !peer.destroy()) {
                return "Could not stop JSpeccy MCP server " + peer.pid() + ".";
            }
        }
        for (ProcessHandle peer : peers) {
            try {
                peer.onExit().get(5, TimeUnit.SECONDS);
            } catch (java.util.concurrent.TimeoutException e) {
                if (!peer.destroyForcibly()) {
                    return "Could not stop JSpeccy MCP server " + peer.pid() + ".";
                }
                try {
                    peer.onExit().get(5, TimeUnit.SECONDS);
                } catch (Exception failure) {
                    return "JSpeccy MCP server " + peer.pid() + " did not stop.";
                }
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return "Interrupted while stopping JSpeccy MCP servers.";
            } catch (java.util.concurrent.ExecutionException e) {
                return "Could not confirm JSpeccy MCP server " + peer.pid() + " stopped.";
            }
        }
        return null;
    }

    static boolean isServer(String[] arguments, String scope) {
        String scopePrefix = "-D" + SCOPE_PROPERTY + "=";
        String peerScope = Arrays.stream(arguments).filter(arg -> arg.startsWith(scopePrefix))
                .map(arg -> arg.substring(scopePrefix.length())).findFirst().orElse("");
        if (!scope.equals(peerScope)) {
            return false;
        }
        boolean mcp = false;
        for (int i = 0; i < arguments.length; i++) {
            String arg = arguments[i];
            if ("mcp".equals(arg) || "--mcp".equals(arg)) {
                mcp = true;
                break;
            }
            String profile = "--spring.profiles.active=";
            String jvmProfile = "-Dspring.profiles.active=";
            if ((arg.startsWith(profile) && hasMcpProfile(arg.substring(profile.length())))
                    || (arg.startsWith(jvmProfile) && hasMcpProfile(arg.substring(jvmProfile.length())))
                    || ("--spring.profiles.active".equals(arg) && i + 1 < arguments.length
                    && hasMcpProfile(arguments[i + 1]))) {
                mcp = true;
                break;
            }
        }
        if (!mcp) {
            return false;
        }
        if (Arrays.asList(arguments).contains("jspeccy.JSpeccyApplication")) {
            return true;
        }
        for (int i = 0; i + 1 < arguments.length; i++) {
            if ("-jar".equals(arguments[i])) {
                try (JarFile jar = new JarFile(arguments[i + 1])) {
                    return "jspeccy.JSpeccyApplication".equals(
                            jar.getManifest().getMainAttributes().getValue("Start-Class"));
                } catch (Exception ignored) {
                    return false;
                }
            }
        }
        return false;
    }

    private static boolean hasMcpProfile(String profiles) {
        return Arrays.asList(profiles.split(",")).contains("mcp");
    }

    static String launchProblem(String[] arguments) {
        for (int i = 0; i < arguments.length; i++) {
            if ("-jar".equals(arguments[i])) {
                if (i + 1 == arguments.length) {
                    return "The server JAR was not specified.";
                }
                try {
                    Path jar = Path.of(arguments[i + 1]).toAbsolutePath().normalize();
                    if (!Files.isRegularFile(jar) || !Files.isReadable(jar)) {
                        return "Server JAR is missing or unreadable: " + jar + ". Rebuild it before restarting.";
                    }
                } catch (InvalidPathException e) {
                    return "The server JAR path is invalid.";
                }
                break;
            }
        }
        return null;
    }

    private McpProcessRestart() {
    }
}
