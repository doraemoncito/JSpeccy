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
- Read/Write SNA/Z80/SP/SZX snapshot formats.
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

For local development without the container, you need Java 21 or newer and Maven 3.9 or newer. The project includes a Maven wrapper, so a separate Maven installation is not required.

## Building the emulator

To build JSpeccy you need Java 21 or newer and Maven 3.9 or newer. The project includes a Maven wrapper, so a separate Maven installation is not required. From the project root, run:

```bash
./mvnw clean package
```

This creates `target/jspeccy.jar`, a Spring Boot JAR that includes the required runtime dependencies. Launch it with `java -jar` (see below); it is not a shell-executable file.

> **Note:** The custom launcher scripts and Maven packaging hook were removed to keep the build simpler. The resulting standard Spring Boot JAR remains runnable with `java -jar`, but direct invocation as `./target/jspeccy.jar` is no longer supported.

The MCP server and its dependencies are included in the ordinary build. To run
it instead of the GUI, select the MCP Spring profile at runtime (see below).

To scan the source code for potential programming issues run the following commands from the console:

```bash
mvn spotbugs:check
mvn spotbugs:gui
```

> **Note:** The Maven wrapper supports `.mvn/jvm.config` to pass JVM arguments to Maven. This file must contain only JVM options; comment lines are not supported and will be interpreted as arguments.

## Running the emulator

To run JSpeccy, you need to have Java 21, or a later version, installed. Run with:

```bash
java -jar target/jspeccy.jar
```

A configuration file named JSpeccy.xml will be created on the user directory.

## Building and running the MCP server

Build the standard JAR and start the headless server with the `mcp` command:

```bash
./mvnw clean package
java -jar target/jspeccy.jar mcp
```

The standard build includes the MCP code and dependencies; `mcp` selects
headless server mode at runtime. The equivalent `--spring.profiles.active=mcp`
option is also supported. The server communicates over standard input/output
(stdio), not an HTTP endpoint; normally an MCP-compatible client starts it. For
example, configure a client with:

```json
{
  "mcpServers": {
    "jspeccy": {
      "command": "java",
      "args": [
        "-jar",
        "/absolute/path/to/target/jspeccy.jar",
        "mcp"
      ]
    }
  }
}
```

Replace the JAR path with its absolute path on your machine. Keep Java available on `PATH`; the process remains running while the client communicates with it over stdin/stdout.

The stdio server supports MCP 2026-07-28 and legacy initialization-based
clients. Modern requests must include the protocol version and client
capabilities in `params._meta`. Call `open_emulator` first, then pass its
`emulator_id` in every emulator tool's arguments. The identifier refers to
the server process's single emulator and changes when it restarts; emulator
state is not shared across processes. Legacy clients keep their existing tool
arguments and initialization handshake. Tool input schemas use JSON Schema
2020-12.

On macOS, the MCP server adds a menu-bar icon with its session name, tool usage,
Restart, and Quit. Each tool's bar and percentage show its share of dispatched
tool calls, followed by its count (including calls returning errors); counts reset
on restart.
Restart stops the current user's other JSpeccy MCP server processes, then replaces
the selected server in place with a fresh emulator and keeps its MCP connection.
Other clients are disconnected; in-flight requests and emulator state are lost.
If the server JAR is missing, restart leaves the server running and reports an error.
If the server JAR is rebuilt while it is running, restart promptly: the old JVM
may otherwise fail when loading classes from the changed JAR.
Set `JSPECCY_MCP_SESSION_NAME` in the MCP server's environment to name the
session. Otherwise, the menu shows the working directory name and process ID.
Pass `-Djava.awt.headless=true` before `-jar` to disable the icon for headless
or remote sessions. The server continues without an icon if the system tray is
unavailable.

For 128K tapes, call `load_tape` with `{"file_path":"/path/game.tzx",
"model":"SPECTRUM128K"}`. Omitting `model` keeps the current model. TAP and
TZX auto-loading starts automatically; an immediate `play_tape` is not needed.
`get_status` reports `tape_block`, `tape_blocks`, and `tape_at_end` as well as
playback state. A stopped tape is not proof that loading succeeded.
Standard 128K SNA snapshots are supported (131103 or 147487 bytes); a 65552-byte
file is not a standard 128K SNA and cannot represent all eight RAM banks.

For a compact screen reading, call `get_screen_text` with `{"format":"text"}`.
The default `cells` format retains per-cell color attributes. `press_key` normally
advances five additional frames after release. Frame counts are sampled, so a
busy emulator can advance beyond the requested duration. `press_key` and
`advance_frames` report `"stopped":"paused"` if a breakpoint or another pause
interrupts them. An MCP breakpoint is one-shot and stops before the instruction;
`get_breakpoint_hit` returns its captured CPU state. Resuming finishes the
interrupted frame. Trace results report events omitted after the 16,384-event
capture limit in `dropped` (or `reads_dropped` and `writes_dropped` for
`invoke_subroutine`). Only the subroutine address is required; omitted register
overrides preserve their values and the default instruction limit is 100,000.
Subroutine calls restore CPU, stack bytes, clock counters and the pending clock
timeout, but their other memory and peripheral effects are not rolled back.
`step` reports `"stopped":"breakpoint"` when its frame is interrupted.
`write_memory` rejects ranges containing mapped ROM or absent RAM without
partially writing them.
Emulator-changing MCP calls are serialized, while pause and status queries remain
available during a bounded run.

On Unix/Linux platforms using X11, Java 8 have a bug redrawing the screen. Java 8 uses the XRender extension by default and this causes some problems. To resolve it, you can test two possible solutions:

First, you can add the option that uses the OpenGL backend:

```bash
java -Dsun.java2d.opengl=True -jar ./target/jspeccy.jar
```

The OpenGL backend solution can be problematic when a good OpenGL driver is not available or X11 is using Mesa. In these cases you can use:

```bash
java -Dsun.java2d.xrender=false -jar ./target/jspeccy.jar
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

## Native code compilation

JSpeccy currently supports experimental compilation to native code using Spring Boot and GraalVM. Whilst the instructions below are aimed at macOS, the process can be adapted work on other operating systems.

Install [GraalVM](https://www.graalvm.org/) using [brew](https://brew.sh):

```bash
echo
echo "Installing GraalVM (https://github.com/graalvm/homebrew-tap)"
brew install --cask graalvm/tap/graalvm-ce-java17
brew upgrade --cask graalvm/tap/graalvm-ce-java17

# On macOS Catalina, you may get a warning that "the developer cannot be
# verified". This check can be disabled in the "Security & Privacy"
# preferences pane or by running the following command:
xattr -r -d com.apple.quarantine "/Library/Java/JavaVirtualMachines/graalvm-ce-java17-22.3.1"
export PATH="/Library/Java/JavaVirtualMachines/graalvm-ce-java17-22.3.1/Contents/Home/bin:$PATH"
export GRAALVM_HOME=/Library/Java/JavaVirtualMachines/graalvm-ce-java17-22.3.1/Contents/Home/
```

If you are managing your Java environments using JEnv, you'll simply need to let JEnv know how to find GraalVM. i.e.

```bash
jenv add /Library/Java/JavaVirtualMachines/graalvm-ce-java17-22.3.1/Contents/Home/
jenv shell graalvm64-17.0.6
```

Verify you are using GraalVM:

```console
% java --version
openjdk 17.0.6 2023-01-17
OpenJDK Runtime Environment GraalVM CE 22.3.1 (build 17.0.6+10-jvmci-22.3-b13)
OpenJDK 64-Bit Server VM GraalVM CE 22.3.1 (build 17.0.6+10-jvmci-22.3-b13, mixed mode, sharing)
```

And finally compile JSpeccy with Maven:

```bash
mvn clean install -P native
```

This will generate an executable artefact in the target directory, which unlike the non-native build artefact, does not include the `.jar` file name extension.

```console
% file ./target/jspeccy
./target/jspeccy: Mach-O 64-bit executable x86_64
```

The target file can be invoked using the following command:

```bash
./target/jspeccy
```
