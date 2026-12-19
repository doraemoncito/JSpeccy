# Ant Attack Fullscreen 128K Mod Technical Specifications

> **Historical, unverified design notes.** Address and memory-layout assumptions are not validated for `Hormigas (Microbyte).tzx`; do not use them to patch the selected source. Current source evidence is in `source/RENDERER_NOTES.md`.

## Project Goal
Create a modern ZX Spectrum 128K version of Ant Attack that utilizes the full 256x192 screen, optimized for performance using a front-to-back rendering approach and stable frame pacing.

## 1. Memory Map (128K Target)

### Primary RAM Allocations
| Address Range | Size | Purpose | Notes |
|---|---|---|---|
| $4000–$5AFF | 6,912 B | Active Display | Screen RAM + Attributes |
| $5B00–$5BFF | 256 B | System/Stack | BASIC System Variables / Stack |
| $5C00–$5C3F | 64 B | Horizon Buffer | 32 bytes current + 32 bytes prev-frame skyline |
| $5C40–$613F | 1,280 B | Expanded Cull Window | 32 x 38 slice (1,216 bytes), replaces $B180 |
| $6140–$67FF | 1,728 B | Sprite Tables | Pre-shifted block/sprite tables (even/odd nibbles) |
| $6800–$7FFF | 6,144 B | Off-Screen Buffer | Full-screen 32 x 192 buffer, replaces $A000 |
| $8000–$BFFF | 16,384 B | Core Engine | Main game code, AI, Sound |
| $C000–$FFFF | 16,384 B | City Map Data | 128 x 128 grid (1 byte per cell) |

### 128K Specific Optimization
- **Shadow Screen**: Utilize Bank 7's shadow screen at $C000 for rendering.
- **Paging**: Page the city map into $8000 when rendering to allow direct-to-screen flips via port $7FFD.

## 2. Rendering Pipeline (Optimized)

### Front-to-Back Occlusion (The "Horizon" Method)
Instead of the original Painter's Algorithm (back-to-front), the mod implements:
1. **Horizon Buffer**: A 32-byte array `HORIZON[0..31]` tracking the highest pixel Y-coordinate drawn per column.
2. **Reverse Traversal**: Iterate the 32x38 window from the front-most corner to the back.
3. **Fast Reject**: If a block's top Y is $\ge$ the current horizon height for those columns, skip drawing entirely.
4. **Partial Draw**: Only draw segments above the current horizon.
5. **Update**: Set `HORIZON` to the new top Y of the drawn block.

### Blitting Optimizations
- **Pre-shifting**: Use pre-calculated block faces for even/odd character alignments to eliminate `RLD`/`RRD` cycles.
- **Empty Cell Skip**: Immediate `OR A / JR Z` check for height-0 cells to avoid subroutine overhead.

## 3. Frame Pacing & Synchronization

### IM2 VBlank Hook
- **ISR Location**: $5B00.
- **Function**: Increment `FRAME_TICKS` every 20ms (50Hz).

### Budgeted Game Loop
- **Target**: 25 fps (every 2nd VBlank) or 16.67 fps (every 3rd VBlank).
- **Sequence**:
    1. Wait for `TARGET_TICKS`.
    2. Push completed buffer to $4000 (eliminate tearing).
    3. Blit HUD overlay (score, radar) directly to $4000 using XOR/OR masks.
    4. Execute game logic $\rightarrow$ Render next frame to off-screen buffer.

## 4. Key Routines & Parameters
- **Cull Window**: 32 x 38 (Expanded from 24 x 28).
- **Off-Screen Buffer**: 32 x 192 (Expanded from 24 x 160).
- **Map Data**: $C000–$FFFF (128 x 128 grid).
