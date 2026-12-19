# Ant Attack 128K Fullscreen Mod - Technical Specification

> **Historical, unverified proposal.** Its `$5C00-$7FFF` allocations, `$A000` buffer, and `$5B00` ISR are not valid assumptions for `Hormigas (Microbyte).tzx`, whose loaded payload begins at `$5C00`. Do not implement this specification; use the current plan and `docs/ant-attack-mod/source/RENDERER_NOTES.md`.

This document outlines the memory map, routine entry points, and patching strategy for expanding the 3D viewport of Ant Attack to a full 256x192 screen on a ZX Spectrum 128K.

## 1. Original Memory Layout (48K)
- **City Map Data**: `$C000`–`$FFFF` (16 KB, 128x128 grid).
- **Visible Window Buffer**: `$B180`–`$B41F` (672 bytes, 24x28 slice).
- **Off-Screen Framebuffer**: `$A000`–`$AFFF` (4 KB, 24x160 pixels).
- **Display File**: `$4000` (Standard Spectrum screen RAM).

## 2. Proposed 128K Fullscreen Memory Map
To avoid collisions and optimize performance, the following allocations are used:

| Address Range | Size | Purpose | Notes |
| :--- | :--- | :--- | :--- |
| `$4000`–`$5AFF` | 6,912 B | Active Display | Standard screen RAM. |
| `$5C00`–`$5C3F` | 64 B | Horizon Buffer | 32 bytes for current skyline, 32 for previous. |
| `$5C40`–`$613F` | 1,280 B | Expanded Cull Window | 32x38 slice (1,216 bytes), replaces `$B180`. |
| `$6140`–`$67FF` | 1,728 B | Pre-Shifted Sprites | Even/Odd nibble alignments for block faces. |
| `$6800`–`$7FFF` | 6,144 B | Full-Screen Buffer | 32x192 pixels, replaces `$A000`. |
| `$8000`–`$BFFF` | 16,384 B | Core Engine | Main game code and logic. |
| `$C000`–`$FFFF` | 16,384 B | City Map | Original map data. |

## 3. Rendering Pipeline & Optimizations

### 3.1 Fullscreen Expansion
- **Cull Routine**: Update loop counters from 24x28 to 32x38. Relocate output pointer to `$5C40`.
- **Draw Routine**: Update horizontal stride from 24 to 32 bytes. Update vertical clipping limit from 160 to 192.
- **Buffer Transfer**: Replace the partial copy loop with a full 6,144-byte transfer from `$6800` to `$4000`.

### 3.2 Performance Optimizations
- **Front-to-Back Rendering**: Implement a 1D occlusion buffer (`HORIZON[]` at `$5C00`).
- **Occlusion Logic**:
    - Iterate grid from nearest to farthest corner.
    - If `Y_top >= HORIZON[X_col]`, skip drawing the block.
    - Otherwise, draw from `Y_top` down to `min(Y_bot, HORIZON[X_col])` and update `HORIZON`.
- **Pre-Shifted Blitting**: Use pre-calculated masks at `$6140` to eliminate dynamic bit-shifting in the inner loop.

## 4. Frame Pacing (50Hz)
- **VBlank ISR**: Implement IM2 interrupt at `$5B00` to increment `FRAME_TICKS`.
- **Main Loop**:
    1. Wait for `TARGET_TICKS` (e.g., 2 for 25fps).
    2. Transfer `$6800` buffer to `$4000` immediately after VBlank.
    3. Overlay HUD directly onto `$4000` using masked OR/XOR.
    4. Process AI and Render next frame into `$6800`.
