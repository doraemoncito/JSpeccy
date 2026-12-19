# ZX Spectrum Development Guidelines

## Build & Verification
- Never run `sjasmplus` or `zcc` directly on the host; they are only installed inside the devcontainer.
- Always compile changes using `make build-asm` (for Z80 assembly) or `make build-c` (for z88dk C).
- Inspect `build/game.lst` or compiler stdout after every build to ensure there are no memory overlaps, syntax errors, or out-of-range relative jumps (`JR`).
- Do **not** run `make run` unless explicitly asked to launch the JSpeccy emulator GUI.

## ZX Spectrum 48K Memory Constraints
- Screen Pixel Memory: `$4000` - `$57FF`
- Screen Attribute Memory: `$5800` - `$5AFF`
- System Variables: `$5B00` - `$5CB5`
- Safe Program RAM: `$5CB6` - `$FFFF` (Default `ORG 32768` / `$8000` is preferred).
- Keep z88dk C code optimized for size (`-SO3 --max-allocs-per-node200000`) and avoid heavy standard library functions (`printf`, `malloc`) unless necessary.
