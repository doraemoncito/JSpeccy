package jspeccy;

import gui.JSpeccy;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;
import org.springframework.context.annotation.PropertySource;

@Configuration
// This property source containing build information is generated at runtime by the spring-boot maven plug-in
@PropertySource("classpath:META-INF/build-info.properties")
public class JSpeccyApplicationConfiguration {

    @Bean
    public BundlePropertyResolver bundlePropertyResolver() {

        return new BundlePropertyResolver();
    }

    // Exclude Swing UI construction from the headless MCP application context.
    @Bean
    @Profile("!mcp")
    public JSpeccy jSpeccy() {

        return new JSpeccy();
    }

}
