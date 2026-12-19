---
sessionId: session-261207-230647-166h
---

# Requirements

## Progress

**Overall: 40% (4 of 10 milestone gates complete).** Count a milestone only when its listed evidence is recorded; do not increase the percentage for unverified assumptions.

- [x] Identify the requested source and inspect its TZX block structure.
- [x] Load the source in the 128K emulator and confirm it reaches the game instructions.
- [x] Record an unmodified gameplay baseline and repeatable input sequence.
- [x] Preserve a disassembly of the loaded source for future modifications.
- [ ] Map this source's code, renderer, data, bank use, and stack boundary.
- [ ] Approve a fullscreen design and safe memory layout from that evidence.
- [ ] Apply minimal, deterministic patches to the source image.
- [ ] Rebuild the output while preserving the original TZX loader and framing.
- [ ] Verify loading, gameplay, viewport, controls, memory safety, and performance.
- [ ] Record final artifact and verification evidence.

Update this checklist and percentage at each completed milestone; leave the percentage unchanged when only investigating a gate.

### Overview & Goals
The goal is to produce a fully playable, fullscreen (256x192) version of *Ant Attack* for the ZX Spectrum 128K. The original viewport dimensions and renderer limits must be measured from the selected source rather than copied from other releases.

### Scope
**In Scope:**
- Binary patching of `Hormigas (Microbyte).tzx`, the Spanish Microbyte distribution of *Ant Attack*.
- Expand the selected source's gathered view and rendered image as required to cover the full display, deriving dimensions and strides from its actual routines.
- Relocate/expand rendering buffers only after proving bank ownership, memory extent, and stack safety for this source.
- Evaluate a front-to-back Horizon occlusion system only after documenting the renderer's depth order and proving that it preserves visibility while improving performance.
- Measure existing frame pacing first; add VBlank synchronization only if measurements show it is needed and a safe interrupt design is specified.
- Use of the `jspeccy-zx-devcontainer:local` devcontainer toolchain (assemblers, disassembler, tape tools such as bin2tap/tap2sna/tapinfo) as needed, complementing the local JSpeccy MCP server.
- Preserve the input tape's loader framing and require successful loading and gameplay in the emulator before accepting the resulting tape.

**Out of Scope:**
- Rewriting the game engine in a high-level language.
- Adding new game features or assets.
- Porting to non-Spectrum platforms.

### Functional Requirements
- **Full Screen Viewport**: The 3D view must fill the entire 256x192 display area.
- **Stable Performance**: The game must run at a consistent frame rate without stuttering, even in dense architectural areas.
- **Playability**: All original game mechanics (movement, ant AI, etc.) must remain intact.
- **128K Compatibility**: The mod must target the Spectrum 128K memory map.

# Technical Design

### Current Implementation
The required source is `Hormigas (Microbyte).tzx`; it is not interchangeable with `ant-attack-2026.tap` or the previously inspected runtime image. `tapinfo.py` reports archive metadata, a BASIC program header/data pair, and a final 41,986-byte standard-speed data block. The final block contains a 41,984-byte (`$A400`) payload; the loader data contains `DD 21 00 5C 11 00 A4` and the payload's initial bytes match memory loaded at `$5C00`. All three standard data blocks have valid XOR checksums. SkoolKit `tap2sna.py` currently fails to simulate the loader (`Failed to fast load block: unexpected end of tape`), so use validated raw-block extraction and JSpeccy runtime checks instead of treating that conversion failure as a tape failure.

The source payload is retained as `docs/ant-attack-mod/source/hormigas-original.bin`; its annotated `z80dasm` listing is `docs/ant-attack-mod/source/hormigas-original.asm` and spans `$5C00-$FFFF`. Listing output is linear over code and data; `z80dasm` reports self-modifying code and non-8080-compatible instructions. Source-specific renderer findings and runtime trace excerpts are in `docs/ant-attack-mod/source/RENDERER_NOTES.md`.

Unmodified boot/gameplay baseline in the 128K emulator: tape auto-load reaches “Niño o Niña (o/a)?”, press `O` to reach “PULSA UNA TECLA”, press `SPACE` for the setup screen “ESTAS PREPARADO?”, then press `SPACE` again to start play. Ten frames later the HUD reports `PUNTOS: 0` and `Rescatados: 0`; the sampled CPU state is PC `$851B`, SP `$7FDF`, I `$98`, IM2. This is one stack sample, not the stack high-water mark. The screen-text tool does not decode the bitmap playfield, so visual comparison and frame-cadence measurements remain open.

The old builder and design files are unsafe for this source: the builder reads only `$8000-$FFFF`, writes a TAP rather than preserving the TZX, uses the wrong boot sequence, assumes `$A000` as the copy source, and patches `$82A0` as a buffer-clear routine. Direct disassembly instead shows `$8100` copying from `$A180`, `$8300` clearing rotating render-buffer regions, and `$82A0` copying object fields. The source-specific view/plane/render structures are documented separately; physical bank ownership, full buffer extents, and stack high-water still need mapping before patching.

Additional active-play traces are recorded in `docs/ant-attack-mod/source/RENDERER_NOTES.md`: a screen-memory write trace confirms `$8100` copies from `$A180` to `$4421` in 30-byte chunks; `$B000-$B17F` and `$B780-$BFFF` are actively read and rejected as extension space; `$C000-$DFFF` had no accesses in separate 100-frame read/write samples but contains non-empty loaded bytes; `$E000-$FFFF` had 4,364 reads and 72 writes in separate 100-frame samples, including accesses at `$F6B9` and `$FCBA`. A `$7000-$7FFF` trace saturated the emulator's 16,384-event capture limit; shorter 20- and 40-frame traces reached write addresses `$7FD0` and `$7FD6` respectively, but do not establish stack high-water. The listing shows IM2 followed by `DI` and no identified `$7FFD` output, but dynamic bank tracing and broader gameplay-state coverage remain required. These observations do not complete the memory-map gate; progress stays at 40%, and no memory range is approved for the patch.

### Proposed Changes
Derive and apply a series of binary patches to the machine code from `Hormigas (Microbyte).tzx` only after validating implementation details against disassembly and runtime evidence. Preserve the TZX as the source of truth and retain its loader/header/framing in the output `hormigas-fullscreen-128k.tzx`; do not convert it to a generic TAP as a shortcut.

#### 1. Memory Relocation & Expansion
- The source loads a `$A400`-byte payload at `$5C00`; treat the complete range `$5C00-$FFFF` as occupied until code/data and runtime use prove individual regions safe.
- The source gathers 21 rows of 32 cells into `$B180-$B41F`; `$B420-$B4FF` holds live state/object records. Runtime writes confirm active plane data beginning at `$B500`; do not expand the gather buffer into adjacent structures.
- Renderer code uses `$A180` as a copy source. `sub_8300` clears 32-byte runs from rotating starts `$A180`, `$A1A0`, and `$A1C0`, with 29 rows and a `$81` row stride, reaching `$AFEF`; these are active buffers, not a free 6 KB allocation.
- The source-specific screen-copy routine at `$8100` copies 30 bytes from each 32-byte source slot across 116 slots, starting at `$A180` and copying through `$AFFE`. Its destination `$4421` is byte column 1 / pixel row 12, so the existing 240×116-pixel viewport occupies x=8–247, y=12–127; the routine uses Spectrum bitmap address progression. A simple 6 KB `LDIR` to `$4000` is not a valid replacement for this layout.
- A same-page extension using `$B000-$B17F` and `$B780-$BFFF` is rejected: 100-frame read traces recorded 704 and 4,992 reads in those ranges respectively. Do not treat either gap as free buffer storage.
- Treat 6,144 bytes as the minimum pixel-data size for a 256x192 1-bit image, not as an approved address. Map paging, all screen/buffer accesses, and stack high-water before selecting banked storage or code locations.

#### 2. Rendering Optimization (Horizon Method)
- Do not reverse the painter's order or add a simplistic horizon test without deriving the scene depth order and visibility rules from the actual renderer.
- Specify horizon initialization, per-column/per-pixel coverage, partial visibility, multi-column blocks, sprites/HUD, clipping, and camera orientations before implementation.
- Compare output against the unmodified renderer in representative scenes; retain occlusion only if it preserves expected visibility and demonstrates a measurable performance benefit.

#### 3. Frame Pacing
- Measure the original frame cadence and counter behavior before changing interrupt handling; the current gameplay sample reports IM2, but does not establish how the source configures or services it.
- Prefer existing pacing if adequate. If interrupt changes prove necessary, specify and validate the vector table, `I` register, ISR location/state preservation, stack use, and compatibility with the source's interrupt and bank-switching routines.
- Derive paging-port behavior and any software mirror from this source's disassembly and runtime traces before changing bank selection.

### Tooling
- **Local JSpeccy MCP server** — primary headless emulator for loading tapes, stepping, tracing memory, and capturing screenshots (no GUI launch; `make run` remains banned per guidelines).
- **Devcontainer `jspeccy-zx-devcontainer:local`** — use as needed to complement the MCP server. Verified available inside: `sjasmplus` and `pasmo` (Z80 assemblers), `zcc`/`sdcc` (C compilers), `z80dasm` (disassembler), Fuse emulator, `gdb`, and the skoolkit toolset at `/opt/skoolkit/bin` (`bin2tap.py`, `tap2sna.py`, `tapinfo.py`, `sna2skool.py`, `skool2asm.py`, ...).
- For Z80 assembly, use `make build-asm` and inspect `build/game.lst` after every build for syntax errors, overlaps, and out-of-range `JR`s. Never run `sjasmplus` or `zcc` directly on the host. If the required build target is unavailable, resolve the build integration before assembling; do not silently substitute a host invocation.
- Tape utilities may be used only after their behavior is checked against the input's actual framing. Do not assume a generic standard-TAP writer can recreate this game's loader format; preserve and validate the required framing and checksums/lengths.
- Do not run `make run`; use the headless emulator for validation.

### Technical Contracts
- **Memory map**: No source address is reserved or approved until the TZX image, active banks, runtime accesses, and stack high-water mark are mapped.
- **Horizon/cull/framebuffer**: Sizes and addresses remain design decisions pending source-specific renderer analysis; calculate them from actual loops and data structures.
- **Interrupts/paging**: Do not add an ISR or change paging until the source's existing implementation and interactions are understood.
- **Tape output**: Preserve the original TZX's block order, loader, pauses, flags, and valid checksums; emulator loading and gameplay are hard release gates.

### Evidence Gates
- No address is approved merely because a generic Spectrum memory map labels it as RAM. Loaded-block maps and runtime access/stack evidence take precedence.
- The existing files under `docs/ant-attack-mod/` describe earlier design proposals; their address assignments and claimed patch/verification results are not validation evidence for this plan.
- Keep the original tape unchanged and compare each generated artifact against it; never accept emulator insertion failure as a tape-format issue to work around without diagnosing the serialization.

# Delivery Steps

### Step 1: establish a reproducible baseline
- Keep `Hormigas (Microbyte).tzx` unchanged. Load it in the 128K headless emulator; record a reproducible sequence from tape load through character selection and gameplay, plus representative screenshots, frame cadence, bank state, relevant memory, and stack high-water mark.
- Preserve a disassembly of the source payload at its verified load origin, with clear notes that linear disassembly also covers embedded data. Record the exact extraction/disassembly command and keep the original TZX untouched.
- Inspect the tape structure and loader behavior before choosing a repacking tool. Map all loaded blocks/banks, entry points, patch sites, renderer data/buffers, and existing memory ownership using disassembly and emulator traces.
- Exercise boot, menu, gameplay, dense scenes, and bank changes. Trace reads/writes/execution over candidate RAM and sample the lowest `SP` across those paths; use a safety margin for stack depth and interrupts.

### Step 2: approve memory and behavior designs
- Approve candidate buffers only after proving they do not contain live code/data, are not accessed by existing code, and remain below the measured stack boundary. Record the evidence and exact address ranges in the implementation notes.
- Identify verified code caves or another safe location for any added routines. Include code size, temporary state, and stack effects in the final memory map.
- Specify the viewport/cull changes against actual renderer loops and coordinate transforms. Independently document any horizon algorithm and frame-pacing change; omit either if correctness or benefit cannot be demonstrated.
- Define the tape rebuild method from observed loader framing, including block boundaries, lengths, checksums, and entry behavior. Do not label the output standards-valid unless that is established by the actual format.

### Step 3: patch incrementally
- Build a deterministic patcher from the untouched original. Require expected byte signatures and lengths at every patch site; abort rather than patching if the input differs.
- First implement and test the minimum viewport/buffer changes. Add horizon occlusion or pacing only as separate, reversible changes after the baseline and memory layout are validated.
- For assembly, use `make build-asm` and inspect `build/game.lst` after every build. Package the result without changing unrelated loader content or the original input.
- Preserve original loader and non-target blocks byte-for-byte; assert that output block lengths/checksums are valid and all patched ranges stay within the approved source map.

### Step 4: load and gameplay verification
- Load the generated `hormigas-fullscreen-128k.tzx` in the headless JSpeccy emulator set to `SPECTRUM128K`. A failed insertion or loader sequence is a hard failure: diagnose and fix the artifact before proceeding.
- Use the source-specific boot sequence recorded in Step 1, including both `SPACE` transitions; do not reuse the `R`/`G`/single-`SPACE` sequence from another tape. Confirm the game reaches active play rather than the setup screen or successful file insertion alone.
- Verify full 256x192 viewport coverage, correct clipping and HUD, representative scene correctness, movement and interaction, bank switching, and no memory/stack corruption.
- Compare frame cadence and dense-scene performance against the original under the same emulator conditions. Require stable target pacing without regressions; retain horizon/pacing changes only when their correctness and benefit are demonstrated.
- Re-run the load and gameplay checks on the final artifact and record the result. Do not use `make run` or declare success based on disassembly/build output alone.