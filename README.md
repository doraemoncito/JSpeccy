# JSpeccy: A multiplatform ZX Spectrum emulator written in Java

[![Stability: sustained](https://masterminds.github.io/stability/sustained.svg)](https://masterminds.github.io/stability/experimental.html)

![JSpeccy](src/main/resources/icons/JSpeccy64x64.png)

- Emulates [ZX Spectrum](https://en.wikipedia.org/wiki/ZX_Spectrum) models 16k, 48k, 128k, +2 and +2a.
- Uses the same Z80 core as the [Z80Core](http://github.com/jsanchezv/Z80Core) project.
- Contended memory emulation.
- Border effects (Aquaplane, The Sentinel).
- Selectable border size (no border, standard, complete and huge).
- High resolution color effects (Uridium, Black Lamp).
- Emulation of screen scanlines, PAL effect or RGB monitor.
- Floating bus emulation (Arkanoid, Sidewize, Cobra).
- Beeper & MIC emulation (Cobra's Arc).
- Read/Write SNA/Z80/SP/SZX snapshot formats and record/replay RZX Time Machine files.
- LOAD/SAVE Tape files in TAP/TZX/CSW formats.
- Emulates Kempston, Sinclair 1/2, Cursor AGF and Fuller joysticks using keyboard cursor keys.
- AY-3-8910 PSG emulation, including Fuller Audio Box, with Mono & Stereo ABC/ACB/BAC modes.
- [Interface I](https://en.wikipedia.org/wiki/ZX_Interface_1) with up to 8 Microdrives, using real emulation when using MDV files.
- [Interface II](https://en.wikipedia.org/wiki/ZX_Interface_2) ROM emulation.
- [Multiface](https://en.wikipedia.org/wiki/Multiface) One/128/Plus 3 emulation.
- ULA+ mode support (up to 64 colors on screen).
- LEC Memory expansion, up to 528 KB, to use LEC CP/M v2.2, using Microdrives as storage.
- Window can be maximized up to x4.
- Selectable emulation speed up to x10 (35 Mhz CPU).
- Translations to English, Spanish and Italian.
- Complete command line support, to integrate JSpeccy with front-ends.
- Support for the [Recreated ZX Spectrum Bluetooth keyboard](https://recreatedzxspectrum.com).
- Browse the ZXInfo catalogue and download ZX Spectrum games directly from the web.
- Headless MCP server for inspecting and controlling the emulator from compatible clients, including CPU state, memory, screen, breakpoints and traces.
- Automatic TAP/TZX loading through MCP, with optional 128K model selection and tape progress reporting.
- RZX Time Machine replay and recording through the GUI, command line, and MCP tools.
- Support for standard 128K SNA snapshots, including both 131103-byte and 147487-byte variants.
- ZX Spectrum development container with assemblers, C toolchains, disassembly and screenshot utilities.
- Map extraction tools and reverse-engineering notes for Ant Attack, Sabre Wulf and Starquake.

## ZX Spectrum Development Tools

This project provides a comprehensive development environment for ZX Spectrum programming through a pre-configured development container.

### Development Container (jspeccy-zx-devcontainer:local)

The project includes a Docker-based development container that provides all the essential tools for ZX Spectrum development:

**Available Tools:**
- **sjasmplus** - Modern Z80 assembler with advanced features
- **z88dk** - Complete Z88DK development kit with C compiler and libraries
- **bin2tap** - Convert binary files to TAP tape format
- **spectrum-screenshot** - Take screenshots of running ZX Spectrum programs
- **SkoolKit** - Tools for disassembly and documentation generation
- **SDCC** - Small Device C Compiler (alternative to z88dk)
- **Pasmo** - Cross-assembler for various 8-bit platforms

**Memory Layout Reference:**
- Screen Pixel Memory: `$4000` - `$57FF`
- Screen Attribute Memory: `$5800` - `$5AFF`
- System Variables: `$5B00` - `$5CB5`
- Safe Program RAM: `$5CB6` - `$FFFF` (Default `ORG 32768` / `$8000` is preferred)

**Build Commands:**
- `make build-asm` - Build assembly language projects
- `make build-c` - Build z88dk C projects

**Code Optimization Guidelines:**
- Keep z88dk C code optimized for size (`-SO3 --max-allocs-per-node200000`)
- Avoid heavy standard library functions (`printf`, `malloc`) unless necessary
- Use the development container's tools as needed to complement the local jspeccy MCP server

### Local Development

For local development without the container, you need Java 25 or newer and Maven 3.9 or newer. The project includes a Maven wrapper, so a separate Maven installation is not required.

## Building the emulator

To build JSpeccy you need Java 25 or newer and Maven 3.9 or newer. The project includes a Maven wrapper, so a separate Maven installation is not required. From the project root, run:

```bash
./mvnw clean package
```

This creates `target/jspeccy-<version>.jar`, a Spring Boot JAR that includes the required runtime dependencies. The version comes from the Maven project version. Launch it with `java -jar` (see below); it is not a shell-executable file.

> **Note:** The custom launcher scripts and Maven packaging hook were removed to keep the build simpler. The resulting standard Spring Boot JAR remains runnable with `java -jar`, but direct invocation as `./target/jspeccy-<version>.jar` is no longer supported.

The MCP server and its dependencies are included in the ordinary build. To run
it instead of the GUI, select the MCP Spring profile at runtime (see below).

To scan the source code for potential programming issues run the following commands from the console:

```bash
mvn spotbugs:check
mvn spotbugs:gui
```

> **Note:** The Maven wrapper supports `.mvn/jvm.config` to pass JVM arguments to Maven. This file must contain only JVM options; comment lines are not supported and will be interpreted as arguments.

## Running the emulator

To run JSpeccy, you need to have Java 25, or a later version, installed. Run with:

```bash
java -jar target/jspeccy-*.jar
```

A configuration file named JSpeccy.xml will be created on the user directory.

## MCP server

The built-in [Model Context Protocol](https://modelcontextprotocol.io/) server
lets compatible clients inspect and control a headless emulator. Build and
launch it with:

```bash
./mvnw clean package
java -jar target/jspeccy-*.jar --mcp
```

The server uses standard input/output (stdio), not HTTP, and is normally
launched by the client. For example:

```json
{
  "mcpServers": {
    "jspeccy": {
      "command": "java",
      "args": [
        "-jar",
        "/absolute/path/to/target/jspeccy-<version>.jar",
        "--mcp"
      ]
    }
  }
}
```

Use the JAR's absolute path and make sure Java is on the client's `PATH`. The
`mcp` command and `--spring.profiles.active=mcp` are equivalent launch options.
The server supports legacy clients and MCP 2026-07-28; modern clients call
`open_emulator`, pass its `emulator_id` to emulator tools, and include the
protocol version and client capabilities in `params._meta`. The ID changes when
the server restarts. Each client starts an independent emulator process, so a
reconnection can succeed even if an earlier session is still running; emulator
state is not shared. Use a trusted client: tools can change emulator state and access local files.

To retain the previous singleton startup guard for cooperating launches, add
`-Djspeccy.mcp.singleton=true` before `-jar` in the Java command. The guard does
not prevent independent default-mode servers from starting.

## RZX Time Machine recordings

JSpeccy reads RZX 0.12/0.13 recordings, including zlib-compressed input or snapshot
blocks, repeated input frames, external snapshots beside the recording, and files
that switch snapshots between input-recording segments. A recording captures the
initial emulator state and the byte returned by every Z80 `IN` operation, allowing
replay without the original keyboard or joystick activity. Protected/encrypted
recordings are not supported.

The Time Machine continuously retains up to the latest five minutes of gameplay,
including the input events and periodic full machine-state checkpoints. Use **Move
back one second** and **Move forward one second** in the GUI's **Time Machine** menu
to browse checkpoints (`Ctrl`+Left/Right also works). Resuming gameplay from an
earlier checkpoint starts a new branch and discards the later events. **Save history**
exports the rolling history as a local `.rzx`; if **Start recording** was explicitly
used, saving exports that standalone recording instead.

The menu can also load a local recording. Loading restores its embedded snapshot
and arms replay; playback begins when emulation resumes. The snapshot's machine
model is selected automatically. The command-line model option remains an explicit override:

```bash
java -jar target/jspeccy.jar game.rzx
java -jar target/jspeccy.jar --model SP128K game.rzx
```

When a command-line file load changes the selected model, JSpeccy prints the
previous and selected models to the console. The MCP server exposes
`start_time_machine_recording`, `save_time_machine_recording`, and
`load_time_machine_recording`; the load tool accepts an optional `model` argument
such as `SPECTRUM128K`. As with snapshot loads, MCP leaves the emulator paused;
call `start_emulation` to begin replay. A detailed RZX format chapter is in the
companion `game-decompilation/hormigas/docs/zx-spectrum-internals` documentation.

## Display troubleshooting

On Unix/Linux platforms using X11, Java 8 have a bug redrawing the screen. Java 8 uses the XRender extension by default and this causes some problems. To resolve it, you can test two possible solutions:

First, you can add the option that uses the OpenGL backend:

```bash
java -Dsun.java2d.opengl=True -jar ./target/jspeccy-*.jar
```

The OpenGL backend solution can be problematic when a good OpenGL driver is not available or X11 is using Mesa. In these cases you can use:

```bash
java -Dsun.java2d.xrender=false -jar ./target/jspeccy-*.jar
```

Please note that the XRender redraw bug is still present in Java 21, so you need still need to the solution described above.

Web: [JSpeccy](http://jspeccy.speccy.org) (only in Spanish, I'm sorry)

## Project documentation summary

The build process includes support for generating a detailed product documentation summary which includes [SpotBugs](https://spotbugs.github.io/) reports and [OWASP](https://owasp.org/) dependency vulnerability reports amongst other useful pieces of information.

To generate the reports run the following command:

```bash
mvn clean install site
```

And then open the resulting [`target/site/index.html`](target/site/index.html) file in a web browser.
