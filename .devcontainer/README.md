# ZX Spectrum development container

Open this repository in a Dev Container to use the Spectrum toolchain alongside
the Java 21 environment required to build JSpeccy.

Included tools:

- `sjasmplus` 1.24.1 and `pasmo` for Z80 assembly. Pasmo can emit `.tap` and
  `.tzx` images with `--tap` and `--tzx`.
- SkoolKit 10.2 (`bin2tap.py`, `tapinfo.py`, and `tap2sna.py`) for converting
  binaries to TAP, inspecting TAP/TZX/PZX files, and loading tapes into snapshots.
- `z88dk` 2.5 (`zcc`, `z80asm`, and its supplied target libraries) and SDCC with
  uCsim for C development and simulation.
- Fuse SDL (`fuse-sdl`), which includes a debugger, plus `xvfb-run` and
  ImageMagick for headless execution and screenshots.
- `z80dasm` for Z80 disassembly and `gdb` for native build debugging.

Example assembly and tape-image commands:

```sh
sjasmplus source.asm
pasmo --tap source.asm game.tap
pasmo --tzx source.asm game.tzx
```

Convert an assembled binary into a TAP image, inspect its blocks, or create a
snapshot by loading a tape:

```sh
bin2tap.py build/game.bin
tapinfo.py build/game.tap
tap2sna.py build/game.tap build/game.z80
```

Build a ZX Spectrum C program with z88dk using `zcc +zx ...`; `ZCCCFG` and
`PATH` are configured in the container. For this Java repository, build JSpeccy
with `./mvnw clean package`.

Run Fuse under a virtual display and capture a snapshot as PNG:

```sh
spectrum-screenshot build/screen.png --snapshot build/game.sna
```

For a tape image, Fuse's auto-loader can be used in the same way:

```sh
spectrum-screenshot build/screen.png --tape build/game.tap --auto-load
```

The helper waits five seconds by default before capturing the virtual display.
Set `SCREENSHOT_DELAY` to adjust the wait, for example
`SCREENSHOT_DELAY=15 spectrum-screenshot build/screen.png --snapshot game.sna`.
Run `fuse-sdl --help` for Fuse options and use its built-in debugger when
running interactively under a display.