Ant Attack full-screen mod feasibility notes
============================================

.. _ant-attack-fullscreen-mod:

These notes record the verified renderer layout and implementation status for
``ant-attack-2026.tap``. The selected target is a 128K ZX Spectrum. Here, “full
screen” means showing a larger area of the city by rendering more map cells at
the game's native pixel scale, not by stretching, duplicating, or otherwise
scaling the existing viewport. A patch meets this requirement only if it
reveals additional city beyond the original view boundaries. No playable
expanded-view patch has been produced; the suggested memory sizes and
free-space assumptions must not be treated as verified patch locations.

These measurements apply to ``ant-attack-2026.tap`` only. They are not a map
for ``Hormigas (Microbyte).tzx``; use the TZX-specific source disassembly and
runtime notes before carrying any address, loader, or patch assumption across.

Current status
--------------

The unmodified ``ant-attack-2026.tap`` was loaded in JSpeccy's
``SPECTRUM128K`` model and reached the title/character-selection screen. The
earlier 48K run reached active gameplay. A preliminary ``COPY_TO_SCREEN``
row-duplication experiment was rejected after clarification: it enlarged
pixels but did not show more of the city. Its patcher and generated TAP were
removed. The optional assembler source is not required for a future
machine-code patch, but a patch still needs coordinated and verified changes
to the native renderer. No 128K modified TAP or AY music conversion exists.

Verified tape and renderer facts
-------------------------------

For this tape image, the TAP CODE header is at file offset ``0x2024`` and
declares 32,767 bytes loaded at ``0x8000``, with start address ``0x800B``. The
payload starts at file offset ``0x203C`` and ends at address ``0xFFFE``. The
city address window is ``0xC000``--``0xFFFF``; its last byte is beyond this
payload and must not be described as tape-authored data. See
`ant-attack-map-notes`_ for the tape/map measurements and extraction workflow.

The runtime bytes at ``0x84A0`` and ``0x8100`` in the tested game match the
published routine entry points for ``DRAW_VIEW`` and ``COPY_TO_SCREEN``. The
original render path has these measured/documented properties:

* ``0xB180``--``0xB41F`` is 672 bytes: 21 rows by 32 gathered view cells, not a
  24-by-28 window.
* ``0xA000``--``0xAFFF`` is a 4,096-byte render buffer representing 256 by 128
  monochrome pixels.
* ``COPY_TO_SCREEN`` at ``0x8100`` copies render-buffer rows 12--127 to screen
  lines 12--127, with 30 bytes per line from the buffer's 32-byte rows. The
  remaining screen area is not supplied by that buffer copy.
* ``DRAW_VIEW`` at ``0x84A0`` gathers and sorts the visible terrain, draws
  terrain and sprites, then calls ``COPY_TO_SCREEN``. The native renderer is a
  painter's algorithm; the disassembly describes the block and sprite draw
  order.

128K target and bank constraints
--------------------------------

The original program remains 48K-compatible when run on a 128K Spectrum; it
does not automatically use the extra RAM. On a standard 128K Spectrum, RAM
banks 5 and 2 are visible at ``0x4000``--``0x7FFF``, and the selected 16K RAM
bank is visible at ``0xC000``--``0xFFFF``. Bank 0 must remain selected whenever
the renderer or game logic reads the existing city map at ``0xC000``. A
different bank can provide additional workspace only while the code explicitly
pages it in and preserves any state needed from bank 0.

The primary bitmap is bank 5 at ``0x4000``; the 128K shadow bitmap is bank 7
at ``0xC000`` when paged for display. Using the shadow screen for tear-free
presentation is not just a one-byte flip in this game: the current renderer
writes a row-major buffer at ``0xA000`` and its copy routine uses the original
screen's interleaved pixel addresses. A 128K renderer must either convert the
expanded buffer into the Spectrum bitmap layout or change the drawing code to
write in that layout. Keep the 7FFD paging lock bit clear until all bank and
screen changes are complete; setting it is irreversible until reset.

These hardware facilities provide possible storage and display strategies,
not an already-safe allocation. The banked workspace, paging points, map access,
sprite and terrain writers, and display-copy timing still need to be traced in
the exact game before patching. AY hardware is present on the 128K model, but
the original tape's sound has not been converted to AY music.

The published disassembly identifies the coupled native-renderer stages:

* ``GATHER_VIEW`` at ``0x83B0`` dispatches to four orientation-specific
  routines and gathers 21 rows of 32 cells into ``VIEW_CELLS``.
* ``BUILD_PLANES`` at ``0x81B0`` sorts six terrain-height layers into
  ``PLANES``; ``DRAW_SCENE`` at ``0x8500`` paints those planes and sprites into
  the 4 KiB buffer.
* ``PROJECT_SPRITES`` at ``0x8600`` uses hard-coded half-row and column bounds;
  buffer clearing and ``COPY_TO_SCREEN`` also assume the original 128-pixel
  render target.

Therefore a larger map window is not achieved by changing the display-copy
loop alone. The gather dimensions, view-cell storage, plane capacity, sprite
projection/clipping, scene drawing and clearing, render target, screen mapping,
attributes, and HUD composition must be designed together. The original 4 KiB
row-major buffer cannot hold a 256-by-192 bitmap (6 KiB), while the screen's
6 KiB bitmap uses interleaved addressing. A direct-to-screen renderer could
avoid a second full-size buffer but would require changing the block/sprite
writers and their clipping/address calculations.

The game source disassembly is available at
https://jonsole.github.io/zx-spectrum-disassemblies/antattack/antattack.asm,
with the copy routine documented at
https://jonsole.github.io/zx-spectrum-disassemblies/antattack/asm/33024.html
and the draw-view routine at
https://jonsole.github.io/zx-spectrum-disassemblies/antattack/asm/33952.html.
These references are valuable, but each proposed byte patch still needs to be
checked against the exact ``ant-attack-2026.tap`` bytes.

Why a safe machine-code patch is not yet available
--------------------------------------------------

* ``VIEW_CELLS`` occupies ``0xB180``--``0xB41F`` and ``PLANES`` occupies
  ``0xB500``--``0xB6FF``. Expanding either in place would overlap live
  variables or the other structure unless storage is relocated and all users
  are updated.
* The earlier suggested ``0x5C00``--``0x7FFF`` workspace is not available:
  this range contains the active BASIC program and variables, system data, and
  the stack. On the 128K target, ``0xC000``--``0xFFFF`` maps bank 0 for the
  city map at relevant times; paging another bank there does not make the map
  safe to overwrite or continuously accessible.
* Candidate ``_PAD`` and ``UNUSED_SCRIPT`` regions are not proven to provide
  the required contiguous memory, and some are reachable from BASIC or game
  control flow. They cannot be treated as free based on their names alone.
* The proposed one-dimensional skyline culler is not proven correct for this
  renderer. A screen-column horizon can discard only pixels proven fully
  hidden by opaque foreground geometry; roofs, exposed side faces, sprites,
  and depth ordering need coverage-aware tests. The original painter's order
  must not be replaced by a heuristic that can erase visible pixels or change
  gameplay.
* A 128K-only implementation may use banked workspace and the shadow screen,
  but must preserve the existing interrupt handler and coordinate bank paging
  with every map read, render operation, and screen update. The shadow screen
  does not remove the need to expand the view gatherer, planes, clipping, and
  drawing logic.

Recommended implementation sequence
------------------------------------

#. Disassemble and label the exact loaded tape, then trace byte ranges and
   callers for all gather variants, plane construction, buffer clearing,
   block/sprite drawing, clipping, display copy, interrupts, and BASIC calls.
#. Target the 128K Spectrum explicitly. Map bank 0, fixed code and system
   memory, the selected C000 bank, bank 5's primary screen, and bank 7's shadow
   screen in every paging state. Leave the paging lock bit clear.
#. Design and prove a banked workspace and page transitions, then choose a
   relocated render target or direct-to-screen design. Expand the native map
   window so each frame includes additional city cells at the original pixel
   scale; do not scale or duplicate the original viewport. Preserve painter
   ordering, and only consider occlusion optimizations after pixel-exact
   comparisons cover all view directions, heights, clipping, and sprites.
#. Rebuild the TAP with correct checksums and loading metadata. Keep the
   unmodified input tape unchanged and give the output a distinct filename.
#. Test the patched TAP from a cold 128K reset in JSpeccy: verify boot,
   title/selection, gameplay, bank transitions, all view directions, movement,
   collision, grenades, rescue/level transition, timer, and repeated rendering.
   Compare reference images and guard every relocated workspace against
   adjacent memory corruption. Test 48K compatibility only if it is an
   explicit release requirement.
#. Treat emulator success as necessary, not proof of perfect physical
   compatibility. Test the exact final TAP on the stated target hardware when
   available, including timing-sensitive frame pacing and tape loading.

Sources and related project work
--------------------------------

* `ant-attack-map-notes`_ documents the map layout and how the existing
  extractor calls the native renderer to stitch full-city images. That
  offline map mosaic is different from a playable full-screen game mod.
* Icemark's memory notes:
  https://www.icemark.com/dataformats/mirrors/3D%20Ant%20Attack.htm
* Published disassembly and renderer explanation:
  https://jonsole.github.io/zx-spectrum-disassemblies/antattack/HowItWorks.html
