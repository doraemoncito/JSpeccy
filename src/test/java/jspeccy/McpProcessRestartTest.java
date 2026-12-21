package jspeccy;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class McpProcessRestartTest {
    @Test
    void identifiesOnlyMcpApplicationsInTheSameScope() {
        assertTrue(McpProcessRestart.isServer(new String[]{
                "jspeccy.JSpeccyApplication", "--spring.profiles.active=other,mcp"}, ""));
        assertTrue(McpProcessRestart.isServer(new String[]{
                "-Dspring.profiles.active=mcp", "jspeccy.JSpeccyApplication"}, ""));
        assertFalse(McpProcessRestart.isServer(new String[]{"jspeccy.JSpeccyApplication"}, ""));
        assertFalse(McpProcessRestart.isServer(new String[]{"other.Main", "mcp"}, ""));
        assertFalse(McpProcessRestart.isServer(new String[]{
                "-D" + McpProcessRestart.SCOPE_PROPERTY + "=test",
                "jspeccy.JSpeccyApplication", "mcp"}, ""));
    }
}
