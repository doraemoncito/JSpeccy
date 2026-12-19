# Ant Attack Fullscreen 128K — Delivery Plan

> **Historical proposal, not implementation guidance for the selected source.** This document targets a different TAP image and contains unverified memory addresses and patch steps. Use `.junie/plans/ant-attack-fullscreen-final.md` for the current `Hormigas (Microbyte).tzx` plan; no fullscreen patch has been validated for that TZX yet.

> Saved copy of the delivery plan for the Ant Attack Fullscreen 128K mod.
> Source: `.junie/plans/ant-attack-fullscreen-final.md`

# Requirements

### Overview & Goals
The goal is to produce a fully playable, fullscreen (256x192) version of the game *Ant Attack* for the ZX Spectrum 128K. This involves transforming the original 192x160 viewport into a full-screen experience while optimizing the rendering engine to maintain a stable frame rate.

### Scope
**In Scope:**
- Binary patching of `ant-attack-2026.tap`.
- Expansion of the cull window from 24x28 to 32x38.
- Relocation and expansion of the off-screen framebuffer to 32x192.
- Implementation of a Front-to-Back Horizon occlusion system to eliminate overdraw.
- Implementation of IM2 VBlank synchronization for stable 25fps pacing.
- Use of the `jspeccy-zx-devcontainer:local` devcontainer toolchain (assemblers, disassembler, tape tools such as bin2tap/tap2sna/tapinfo) as needed, complementing the local JSpeccy MCP server.
- Verification of the resulting `.tap` file in the emulator.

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
The original game uses a "Painter's Algorithm" (back-to-front) rendering a 192x160 viewport. It utilizes a cull window at `$B180` and an off-screen buffer at `$A000`.

### Proposed Changes
We will apply a series of binary patches to the original Z80 code to implement the optimizations documented in `docs/ant-attack-mod/`.

#### 1. Memory Relocation & Expansion
- **Cull Window**: Move from `$B180` (24x28) to `$5C40` (32x38). This prevents buffer overflow and provides enough map data for the wider screen.
- **Off-Screen Buffer**: Move from `$A000` (4KB) to `$6800` (6KB) to accommodate the 32x192 resolution.

#### 2. Rendering Optimization (Horizon Method)
- Replace the back-to-front draw order with a front-to-back approach.
- Introduce a **Horizon Buffer** at `$5C00`.
- Insert a `CHECK_OCCLUSION` routine: before drawing a block, the engine checks if its top Y-coordinate is above the current horizon. If not, the block is skipped.

#### 3. Frame Pacing
- Implement an IM2 interrupt handler at `$5B00` to track VBlanks.
- Modify the main game loop to wait for a specific number of ticks, ensuring a locked 25fps cadence.

### Tooling
- **Local JSpeccy MCP server** — primary headless emulator for loading tapes, stepping, tracing memory, and capturing screenshots (no GUI launch; `make run` remains banned per guidelines).
- **Devcontainer `jspeccy-zx-devcontainer:local`** — use as needed to complement the MCP server. Verified available inside: `sjasmplus` and `pasmo` (Z80 assemblers), `zcc`/`sdcc` (C compilers), `z80dasm` (disassembler), Fuse emulator, `gdb`, and the skoolkit toolset at `/opt/skoolkit/bin` (`bin2tap.py`, `tap2sna.py`, `tapinfo.py`, `sna2skool.py`, `skool2asm.py`, ...).
- **Tool freedom** — the agent may choose the best tool for each job (assembler, disassembler, tape builders/packers such as bin2tap, Python scripting, hex editing). There is NO requirement to hand-write Z80 machine code bytes; new routines (e.g. CHECK_OCCLUSION, VBLANK_ISR) may be written in assembly source and assembled with sjasmplus/pasmo/zcc inside the devcontainer, or produced by any other effective means.
- Per project guidelines, assemblers/compilers (`sjasmplus`, `zcc`) must never run on the host — always invoke them inside the devcontainer (or via the project's build targets when available).

### Technical Contracts
- **Horizon Buffer**: 32 bytes at `$5C00`.
- **Cull Buffer**: 1,216 bytes at `$5C40`.
- **Off-Screen Buffer**: 6,144 bytes at `$6800`.
- **VBlank ISR**: Located at `$5B00`.

### Architecture Diagram
```mermaid
graph LR
    Map[$C000 Map Data] --> Cull[Cull Routine]
    Cull --> CullBuf[$5C40 Cull Buffer]
    CullBuf --> Render[Horizon Renderer]
    Horizon[ $5C00 Horizon Buffer] --> Render
    Render --> OSBuf[$6800 Off-Screen Buffer]
    OSBuf --> Screen[$4000 Display RAM]
    VBlank[$5B00 IM2 ISR] --> Loop[Game Loop Pacing]
    Loop --> Render
```

# Delivery Steps

### Step 1: implement-binary-patching-script
The modified tape is created by patching/rebuilding the original game with the best available tooling — the approach is not restricted to hand-assembled Z80 machine code.

- Implement the patching/build tooling (e.g. Python scripts and/or devcontainer tape tools such as `bin2tap.py`, `tap2sna.py`, `tapinfo.py`) that processes `ant-attack-2026.tap` and emits a standards-valid tape.
- Apply the modifications for Cull Window relocation ($B180 → $5C40) and Off-Screen Buffer relocation ($A000 → $6800).
- Implement the `CHECK_OCCLUSION` and `VBLANK_ISR` routines with the most suitable tooling — e.g. Z80 assembly source assembled with sjasmplus/pasmo/zcc inside the devcontainer, or any other effective approach — and place them in the free RAM slots ($5B00, $5C00).
- Update loop counters and strides in the renderer to support 32x192 resolution.
- Use the `jspeccy-zx-devcontainer:local` devcontainer as needed for assembling, disassembling (z80dasm), and tape packaging, complementing the local JSpeccy MCP server.
- Save the resulting tape as `ant-attack-fullscreen-128k.tap`.

### Step 2: verify-fullscreen-gameplay
The patched game is verified in the emulator to ensure it is fully playable and fullscreen.

- Load `ant-attack-fullscreen-128k.tap` into the JSpeccy emulator (prefer the local JSpeccy MCP server for headless verification; use devcontainer tooling — e.g. Fuse under xvfb with `spectrum-screenshot` — for supplementary evidence if needed).
- Set the emulator model to `SPECTRUM128K`.
- Verify that the viewport occupies the full 256x192 screen.
- Confirm that the frame rate is stable (25fps) and that the Horizon occlusion prevents rendering lag in dense city areas.
- Test basic gameplay (movement and interaction) to ensure the engine patches didn't break the game logic.