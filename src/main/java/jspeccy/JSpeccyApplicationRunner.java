package jspeccy;

import lombok.extern.slf4j.Slf4j;
import org.jspecify.annotations.NonNull;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.ExitCodeGenerator;
import org.springframework.context.ApplicationContext;
import org.springframework.core.env.Environment;
import org.springframework.stereotype.Component;
import picocli.CommandLine;

/** Selects the GUI or MCP runtime after Spring has prepared the application context. */
@Component
@Slf4j
public class JSpeccyApplicationRunner implements CommandLineRunner, ExitCodeGenerator {

    private final ObjectProvider<JSpeccyCommand> commandProvider;
    private final CommandLine.IFactory factory;
    private final ApplicationContext applicationContext;
    private final Environment environment;
    private int exitCode;

    /**
     * Creates the runner with lazy GUI-command lookup so MCP mode can start without GUI beans.
     *
     * @param commandProvider provider for the GUI command, absent in MCP mode
     * @param factory Picocli factory used to instantiate command-line components
     * @param applicationContext Spring context containing the MCP command bean
     * @param environment active Spring profiles
     */
    @Autowired
    public JSpeccyApplicationRunner(final ObjectProvider<JSpeccyCommand> commandProvider,
                                     final CommandLine.IFactory factory,
                                     final ApplicationContext applicationContext,
                                     final Environment environment) {

        this.commandProvider = commandProvider;
        this.factory = factory;
        this.applicationContext = applicationContext;
        this.environment = environment;
    }

    /** Dispatches startup to the MCP stdio server or the regular Picocli GUI command. */
    @Override
    public void run(String @NonNull ... args) {

        if (System.getProperty("com.sun.management.jmxremote") == null) {
            log.info("JMX Remoting is disabled");
        } else {
            String portString = System.getProperty("com.sun.management.jmxremote.port");
            if (portString != null) {
                log.info("JMX server is running on port {}", Integer.parseInt(portString));
            } else {
                log.warn("JMX remote port is not configured");
            }
        }

        // Check if MCP profile is active
        if (environment != null && environment.acceptsProfiles("mcp")) {
            log.info("MCP mode active, starting MCP server");
            // MCP command is registered as a Spring bean with @Profile("mcp")
            // Use ApplicationContext to find it by looking for a Runnable bean with the right name
            try {
                String[] beanNames = applicationContext.getBeanNamesForType(Runnable.class);
                for (String beanName : beanNames) {
                    Object bean = applicationContext.getBean(beanName);
                    if (bean.getClass().getSimpleName().equals("JSpeccyMcpCommand")) {
                        ((Runnable) bean).run();
                        exitCode = 0;
                        return;
                    }
                }
                log.error("MCP command bean not found in application context");
                exitCode = 1;
            } catch (Exception e) {
                log.error("Failed to start MCP server", e);
                exitCode = 1;
            }
            return;
        }

        // Default GUI mode: use picocli for argument parsing
        JSpeccyCommand guiCommand = commandProvider.getIfAvailable();
        if (guiCommand != null) {
            CommandLine commandLine = new CommandLine(guiCommand, factory)
                    .setCaseInsensitiveEnumValuesAllowed(true);
            exitCode = commandLine.execute(args);
        } else {
            log.error("No command available - this should not happen");
            exitCode = 1;
        }
    }

    /** Returns the exit status produced while dispatching the selected runtime. */
    @Override
    public int getExitCode() {

        return exitCode;
    }

}
