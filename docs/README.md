# JSpeccy Documentation

This directory contains the project documentation platform for **JSpeccy**, a
multiplatform ZX Spectrum emulator written in Java.

The documentation is built using:

- [Sphinx](https://www.sphinx-doc.org/)
- [MyST Markdown](https://myst-parser.readthedocs.io/)
- [Mermaid](https://mermaid.js.org/)
- [UV](https://docs.astral.sh/uv/)
- [Read the Docs Theme](https://sphinx-rtd-theme.readthedocs.io/)

## Prerequisites

- Python 3.11+
- [UV](https://docs.astral.sh/uv/getting-started/installation/)
- `make`

## First Build

```bash
cd docs

uv sync

make html
```

## Open Documentation

macOS:

```bash
open _build/html/index.html
```

Linux:

```bash
xdg-open _build/html/index.html
```

Windows:

```cmd
start _build/html/index.html
```

## Common Commands

Build documentation:

```bash
make html
```

Clean build output:

```bash
make clean
```

Validate links:

```bash
make linkcheck
```

Show all available Sphinx commands:

```bash
make help
```

## Documentation Structure

The documentation platform is organized into the following sections:

- **Getting Started** — install and run the emulator and the MCP server
- **Development** — build from source, project layout, debugging
- **Testing** — strategy, unit and integration tests
- **Deployment** — release process and GitHub Pages
- **Operations** — monitoring, snapshots, and troubleshooting
- **Reference** — the full MCP tool reference and JSON-RPC protocol details
- **How-To Guides** — connecting Claude Desktop / JetBrains IDE, loading programs
- **Architecture** — system overview and service topology
- **Reverse Engineering** — snapshot-specific investigation notes and workflows

Additional sections may be added at any time without restructuring the
infrastructure.

## The MCP Server

JSpeccy ships a headless [Model Context Protocol](https://modelcontextprotocol.io/)
stdio server so that AI assistants (Claude Desktop, JetBrains IDE, and similar
tools) can drive the ZX Spectrum emulator for program development, debugging,
and testing.

The server is started with:

```bash
# Build the standard JAR, which includes the MCP server
./mvnw clean package

# Launch the MCP stdio server
java -jar target/jspeccy.jar --spring.profiles.active=mcp
```

The standard Maven build includes the MCP sources and dependencies; the runtime
Spring profile selects headless server mode. The build produces a standard
Spring Boot JAR, launched with `java -jar` rather than directly as
`./target/jspeccy.jar`. The custom launcher scripts and packaging hook were
removed to simplify the build.

See the [MCP Tool Reference](06_reference/mcp_tools.rst) and the
[How-To Guides](07_how_to_guides/index.md) for usage.

## Mermaid Diagrams

Markdown example:

````markdown
```mermaid
flowchart LR
A --> B
```
````

RST example:

```rst
.. mermaid::

   flowchart LR
      A --> B
```

## Deployment

Documentation is automatically deployed through GitHub Actions to GitHub Pages.
See the [Deployment](04_deployment/index.md) section for details.
