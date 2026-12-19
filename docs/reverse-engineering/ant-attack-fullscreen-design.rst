Ant Attack Fullscreen 128K Mod Design Notes
=============================================

.. _ant-attack-fullscreen-design:

.. warning::

   Historical design notes for other Ant Attack releases only. The addresses,
   memory map, TAP extraction steps, and patch strategy below are not validated
   for ``Hormigas (Microbyte).tzx``; use the current source notes and plan for
   that TZX instead.

Design notes derived from the issue task: create a modern ZX Spectrum version of
Ant Attack using the full 256×192 screen on a 128K Spectrum. These notes combine
research from jonsole's disassembly, gioscalzo's Antescher analysis, Icemark's
memory map, and the task requirements.

Goal
----

Generate a playable 128K ZX Spectrum game (modified TAP file) that expands
Ant Attack's 3D viewport to use the full 256×192 screen, showing more of the
city at native pixel scale. The game must run at a consistent frame rate using
optimizations from the original "Soft Solid 3D" engine.

Key Memory Addresses (from jonsole disassembly)
-----------------------------------------------

City Map Data (0xC000–0xFFFF)
   128×128 city grid, 16 KB total. One byte per cell; bits 0–5 are block
   heights (ground to level 6), upper bits store entity/ant flags.

View Cells Buffer (0xB180–0xB41F)
   672 bytes: 21 rows × 32 cells. GATHER_VIEW reads the map along diagonals
   from VIEW_ORIGIN into this buffer.

Planes Buffer (0xB500–0xB6FF)
   512 entries. BUILD_PLANES sorts visible terrain by height; DRAW_SCENE paints
   these planes back-to-front (painter's algorithm).

Game Variables (0xB420–0xB44F)
   - 0xB420: VIEW_ORIGIN, packed x (column) and y (row) camera coordinates
   - 0xB422: VIEW direction (0–3)
   - 0xB428: RANDOM_BITS for RNG
   - 0xB42F: AMMO (grenades remaining)
   - 0xB431: PLAYER_ENERGY
   - 0xB436: TIME (game clock)

Render Buffer (0xA000–0xAFFF)
   4 KB off-screen buffer, 256×128 monochrome pixels. Renderer draws here
   before COPY_TO_SCREEN copies rows 12–127 to screen RAM at 0x4000.

Objects (0xB480–0xB4FF)
   16-byte records for PLAYER, RESCUEE, GRENADE, and 5 ANTs. Each has
   position (x,y,height), sprite frame, facing direction, flags, and state.

Key Routine Entry Points
------------------------

DRAW_VIEW (0x84A0)
   Main renderer: calls GATHER_VIEW, BUILD_PLANES, CLEAR_BUFFER_ROWS (4×),
   PROJECT_SPRITES, SCROLL_VIEW, SORT_SPRITES, SPRITE_DISTANCES,
   SELECT_BLOCK_DRAWER, DRAW_SCENE, COPY_TO_SCREEN.

GATHER_VIEW (0x83B0)
   Dispatches to 4 orientation-specific routines, gathers 21 rows of 32 cells.

BUILD_PLANES (0x81B0)
   Sorts 6 terrain-height layers into PLANES array.

CLEAR_BUFFER_ROWS (0x82A0)
   Clears visible rows of the render buffer.

PROJECT_SPRITES (0x8600)
   Projects objects onto PLANES using isometric projection formulas.

DRAW_SCENE (0x8500)
   Paints terrain planes and sprites into the render buffer.

COPY_TO_SCREEN (0x8100)
   Copies render-buffer rows 12–127 to screen lines 12–127, 30 bytes per line
   from the buffer's 32-byte rows.

GAME_FRAME (0x8E40)
   Main game loop frame handler; calls DRAW_VIEW.

Fullscreen Expansion Strategy
-----------------------------

The issue proposes several approaches. The chosen strategy is a Python-based
binary patcher that modifies the loaded TAP payload:

1. **Expand the Gather Window**: Increase VIEW_CELLS from 21×32 (672 bytes) to
   a larger grid (e.g., 28×36 = 1008 bytes) to show more map cells.

2. **Relocate Buffers for 128K**: Use 128K RAM banks for expanded buffers:
   - VIEW_CELLS moved to bank 1 (0xC000 when paged)
   - PLANES expanded and relocated
   - Render buffer expanded from 4KB to 6KB for 256×192 pixels

3. **Expand Render Buffer**: Change from 256×128 (4KB) to 256×192 (6KB).
   On 128K, use bank 7 shadow screen at 0xC000 for direct rendering.

4. **Update COPY_TO_SCREEN**: Modify the copy loop to handle 192 pixel rows
   instead of 128, and 32 bytes per line for full width.

5. **Performance Optimizations** (from the issue notes):
   - Front-to-back drawing with column height buffer (skyline algorithm)
   - Pre-shifted block sprites for even/odd column alignments
   - Skip empty ground cells with fast OR A / JR Z check
   - Direct-to-screen rendering using 128K shadow screen paging

128K Memory Bank Layout
-----------------------

Bank 0: City map (0xC000–0xFFFF when paged)
Bank 1: Expanded VIEW_CELLS + PLANES buffers
Bank 5: Primary screen bitmap (0x4000–0x57FF)
Bank 7: Shadow screen for tear-free double buffering

Paging via port 0x7FFD:
   - Bit 0-3: Select 16K bank at 0xC000–0xFFFF
   - Bit 4: Select 16K bank at 0x4000–0x7FFF (0=bank 5/2, 1=bank 6/3)
   - Bit 7: Lock bit (irreversible until reset)

Implementation Approach
-----------------------

Rather than patching individual Z80 instructions (which requires precise
byte-level analysis of every routine), the approach is:

1. Create a Python script that reads the ant-attack-2026.tap file
2. Extract the CODE payload (32,767 bytes at 0x8000)
3. Apply targeted binary patches to expand renderer dimensions
4. Insert new machine code for expanded buffer operations
5. Write the modified payload back to a new TAP file

The patches focus on:
- Changing hardcoded constants in GATHER_VIEW (row count 21→28)
- Relocating VIEW_CELLS pointer from 0xB180 to new location
- Expanding CLEAR_BUFFER_ROWS to clear 192 rows
- Modifying COPY_TO_SCREEN row range from 12–127 to 0–191
- Adjusting sprite projection bounds

References
----------

- jonsole disassembly: https://jonsole.github.io/zx-spectrum-disassemblies/antattack/
- Antescher analysis: https://gioscalzo.com/blog/antescher-how-ant-attack-works/
- Icemark memory map: https://www.icemark.com/dataformats/mirrors/3D%20Ant%20Attack.htm
- Existing project docs: ant-attack-map-notes.rst, ant-attack-fullscreen-mod.rst
