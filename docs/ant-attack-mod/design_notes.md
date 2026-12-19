# Ant Attack Fullscreen 128K Mod Design Notes

> **Historical proposal only.** This memory map and IM2 design were not validated against `Hormigas (Microbyte).tzx`; `$5C00-$7FFF` is inside that source's loaded payload and `$5B00` has not been established as a safe ISR location. Do not implement this layout; see `source/RENDERER_NOTES.md` and the current `.junie/plans/ant-attack-fullscreen-final.md`.

## Goal
Create a modern ZX Spectrum 128K version of Ant Attack that utilizes the full 256x192 screen and maintains a stable framerate.

## 1. Memory Layout (128K Target)
The mod leverages the 128K memory map to eliminate expensive buffer copies.

| Address Range | Size | Purpose |
|---|---|---|
| $4000–$5AFF | 6,912 B | Active Display (Screen RAM + Attributes) |
| $5B00–$5BFF | 256 B | BASIC System Variables / Stack |
| $5C00–$5C3F | 64 B | Column Horizon Buffer (32 bytes + 32 bytes prev-frame skyline) |
| $5C40–$613F | 1,280 B | Expanded Cull Window (32 x 38) |
| $6140–$67FF | 1,728 B | Pre-Shifted Block & Sprite Tables |
| $6800–$7FFF | 6,144 B | Full-Screen Off-Screen Buffer (32 x 192) |
| $8000–$BFFF | 16,384 B | Core Engine (Game Code, AI, Sound) |
| $C000–$FFFF | 16,384 B | City Map Data (Banked/Paged) |

## 2. Rendering Optimizations

### Front-to-Back Occlusion (Horizon Buffer)
- **Algorithm**: Reverse the grid loop to draw from nearest to farthest.
- **Data Structure**: `HORIZON[0..31]` array tracking the highest pixel Y-coordinate drawn per column.
- **Logic**:
    - If a block's top $Y_{top} \ge H_{min}$ (where $H_{min}$ is the current horizon), skip the block.
    - Otherwise, draw only the visible segment and update `HORIZON`.
- **Entities**: Ants and players are clipped against the horizon but do not update it (transparency).

### 128K Shadow Screen
- Use Bank 7's shadow screen for rendering.
- Flip buffers using port `$7FFD` for tear-free updates.

## 3. Frame Pacing & Synchronization
- **IM2 VBlank**: Implement an Interrupt Mode 2 routine at `$5B00` to count frames.
- **Target Framerate**: Lock to 25 fps (every 2nd VBlank) or 16.67 fps (every 3rd VBlank).
- **Loop**:
    1. Wait for target VBlank.
    2. Flip screen buffer.
    3. Blit HUD overlay directly to active screen.
    4. Run game logic and render next frame into the shadow buffer.

## 4. Viewport Expansion
- **Cull Window**: Increase from 24x28 to 32x36 (or 32x38) to fill the screen.
- **Buffer Stride**: Update horizontal stride from 24 to 32 bytes.
- **Clipping**: Update vertical clipping limit from 160 to 192.
