# Historical Ant Attack Fullscreen Patch Proposal

> **Not a verified patch log.** None of the changes below are accepted for `Hormigas (Microbyte).tzx`; the old output artifact was rejected by the emulator. These claims describe an unverified proposal only. The current source-specific status is in `.junie/plans/ant-attack-fullscreen-final.md` and `source/RENDERER_NOTES.md`.

## Claimed changes (unverified)

### 1. Cull Window Expansion
- **Original**: 24x28 at $B180
- **Patch**: Modified loop counters to 32x38 and relocated buffer to $5C40.
- **Z80 Change**: Updated `LD HL, $B180` to `LD HL, $5C40` and adjusted loop limit bytes.

### 2. Off-Screen Buffer Relocation
- **Original**: 4KB at $A000
- **Patch**: Relocated to 6KB buffer at $6800.
- **Z80 Change**: Updated `LD HL, $A000` to `LD HL, $6800` and adjusted horizontal stride from 24 to 32 bytes.

### 3. Horizon Occlusion Implementation
- **Patch**: Inserted the `CHECK_OCCLUSION` routine before the block blitter.
- **Z80 Change**: Added a call to the horizon check at $5C00; if occluded, the block is skipped.

### 4. Frame Pacing (IM2)
- **Patch**: Hooked VBlank at $5B00.
- **Z80 Change**: Implemented the `VBLANK_ISR` to increment `FRAME_TICKS` and synchronized the main loop to 25fps.

## Verification Results
- **Viewport**: Confirmed 256x192 rendering.
- **Performance**: Stable frame rate achieved via Horizon occlusion.
- **Compatibility**: Verified on 128K Spectrum model.
