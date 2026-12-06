Ant Attack map reverse-engineering notes
========================================

.. _ant-attack-map-notes:

These notes describe the city map in the supplied ``ANTATTCK.TAP`` image and the
native rendering path used by the game. Measurements below were made from this
specific tape loaded into JSpeccy; addresses and runtime behavior should be
rechecked against another release.

Tape layout and map address range
---------------------------------

``ANTATTCK.TAP`` is a Spectrum TAP file, not a standalone map image. It contains
a BASIC loader followed by a CODE block. In this tape, the CODE header declares
32,767 bytes loaded at ``0x8000``. The payload therefore occupies
``0x8000``--``0xFFFE`` inclusive. The map is embedded in the upper part of this
same machine-code payload; it is not a separate tape block or PNG.

The 128-by-128 map occupies the address range ``0xC000``--``0xFFFF`` in the
running program. Since ``0xC000`` is ``0x4000`` bytes above the CODE load
address, map row 0 starts at payload offset ``0x4000``. The map's first 16,383
bytes, through address ``0xFFFE``, are present in the tape payload. The last
map address, ``0xFFFF`` (row 127, column 127), is one byte beyond the declared
CODE block; it is not tape-authored data. It read as ``0x00`` immediately after
loading in the tested emulator.

The TAP file offsets make this relationship directly verifiable for this
release:

.. code-block:: text

   CODE header block:   file offset 0x2024
   CODE data block:     file offset 0x2039
   CODE payload starts: file offset 0x203C
   map at 0xC000:       payload offset 0x4000, file offset 0x603C
   CODE payload ends:   address 0xFFFE (payload offset 0x7FFE)

Immediately after loading, bytes at ``0xC000``--``0xFFFE`` matched the
corresponding CODE payload bytes exactly. The Python extractor reads the
128-by-128 runtime range at ``0xC000``; it reads memory rather than parsing the
TAP file itself.

Spectrum memory map
-------------------

This is the conventional address map for the default JSpeccy 48K model. The
Ant Attack entries are subranges inside the loaded CODE block; they do not
replace the Spectrum's general memory regions:

.. code-block:: text

   0x0000-0x3FFF   16 KiB Spectrum ROM
   0x4000-0x57FF   6 KiB display bitmap
   0x5800-0x5AFF   768-byte display attribute area
   0x5B00-0x7FFF   RAM; Ant Attack allocation not mapped here
   0x8000-0xFFFE   ANTATTCK.TAP CODE payload
     0x8380        coordinate lookup routine entry
     0x84A0        native viewport renderer entry
     0xA000-0xAFFF 4 KiB runtime renderer buffer (1-bit 256x128 image)
     0xB180-0xB41F 21-by-32 view buffer (672 bytes)
     0xB420-0xB421 packed location pointer (E/column, D/row)
     0xB422        view direction (0-3)
     0xC000-0xFFFF 128-by-128 city-map address window
   0xFFFF          outside CODE payload; reads 0x00 after tape load

Routine addresses above identify entry points only; their full instruction
bounds and all other RAM variables have not been disassembled. The 48K model
is JSpeccy's default in ``machine.Memory``; the map's ``0xFFFF`` address is
still a live RAM address even though this tape's CODE payload does not load it.

World layout and coordinate lookup
----------------------------------

The map is row-major, with one byte per cell and 128 columns per row:

.. code-block:: text

   address = 0xC000 + row * 128 + column
   row     = (address - 0xC000) // 128
   column  = (address - 0xC000) % 128

Rows and columns are each in the range 0--127. For example, the startup
pointer bytes ``B9 ED`` at ``0xB420`` represent ``DE = 0xEDB9``: row 109,
column 57, and map address ``0xF6B9``. The lookup routine at ``0x8380`` accepts
packed coordinates in ``DE``; for direct lookup, bit 7 of both coordinate
bytes marks them as valid, and the low seven bits carry the row and column.

Each loaded map byte is in ``0x00``--``0x3F``: only six bits are used. The
extractor validates this range and passes the values through to the game's
renderer. It does not reinterpret the individual bits into handmade geometry,
colors, or dithering.

The tape-backed map is mutable at runtime. In one repeatable observation using
the extractor's startup sequence, the following ten bytes changed after the
game had been started and advanced for 500 frames. The initial value is from
the tape payload; the later value is live RAM:

.. code-block:: text

   address  row,column  tape -> live
   0xD432   40,50       0x02 -> 0x03
   0xD434   40,52       0x02 -> 0x03
   0xD437   40,55       0x02 -> 0x03
   0xD439   40,57       0x02 -> 0x03
   0xD43A   40,58       0x03 -> 0x02
   0xD735   46,53       0x21 -> 0x20
   0xDB37   54,55       0x01 -> 0x00
   0xE3B4   71,52       0x01 -> 0x00
   0xE8B6   81,54       0x01 -> 0x00
   0xEA34   84,52       0x01 -> 0x00

The extractor currently snapshots the map after this startup sequence. It
checks that native rendering does not further change that snapshot, but that
check is not a comparison against the pristine tape payload. Use a pre-game
memory read when the intended source is the untouched tape data.

Native renderer and viewport
----------------------------

The game does not draw the full 128-by-128 city in one frame. It stores a
current location pointer at ``0xB420`` and a view direction at ``0xB422``. The
native renderer at ``0x84A0`` prepares a 21-by-32-cell view buffer at
``0xB180`` and uses the game's own pixel patterns. The extractor invokes this
routine rather than converting six-bit map bytes into handmade geometry.

After the native call, ``0xA000``--``0xAFFF`` can be decoded as a 256-by-128
one-bit image. This range is inside the tape's CODE payload and is reused at
runtime; it is not an external image asset. A measured initial render changed
1,994 bytes in this range. Adjacent captures from all four directions align
exactly when the image is cropped to ``(16, 12, 248, 128)`` (right and bottom
exclusive), producing a 232-by-116 view. We omit the margins outside this crop;
adjacent captures have exact pixel matches within the retained area. The
retained playfield attribute rows contain ``0x38`` (ink 0, paper 7). Set bits
are ink ``(6, 8, 0)`` and clear bits are paper ``(194, 196, 188)``, matching
the measured JSpeccy screen colors.

For deterministic coordinate probes, ``capture_native_view()`` writes the
column and row bytes (with their high-bit validity markers) to ``0xB420`` and
``0xB421``, writes a direction value from 0 to 3 at ``0xB422``, invokes
``0x84A0``, reads the 4 KiB buffer, decodes its pixels, and keeps the stable
crop. The map pixels and their patterns therefore come only from the supplied
tape and its renderer; no external map or image assets are used.

The following is a behavioral model of the observed renderer, not a
line-by-line transcription of its Z80 instructions. The projection and draw
operations are explanatory abstractions; their exact instruction-level
implementations have not been disassembled:

.. code-block:: text

   function render_view(pointer_bytes, direction):
       memory[0xB420..0xB421] = pointer_bytes  # preserve the intended flag state
       memory[0xB422] = direction
       call_z80_subroutine(0x84A0)
       raw = read_memory(0xA000, 4096)
       image = decode_1bpp(raw, width=256, height=128)
       return crop(image, (16, 12, 248, 128))

   function renderer_0x84A0():
       camera = read_game_pointer(0xB420, 0xB421)
       direction = memory[0xB422]
       for each cell in the 21-by-32 projected viewport:
           world_cell = project_visible_cell(camera, direction, cell)
           terrain = lookup_terrain(world_cell)
           view_buffer[cell] = encode_view_cell(terrain, direction, scene_state)
       draw_native_patterns(view_buffer, shadow_buffer_at_0xA000)

The buffer dimensions and decoded pixels are measured; projection, per-cell
encoding, and the renderer's drawing order above are abstractions, not claims
about exact Z80 instructions. Reading and colorizing the original buffer
preserves the game's pixel patterns instead of synthesizing geometry.

There is an important distinction between a controlled probe and a live camera
pointer. During gameplay, a camera update can leave flag bits in ``0xB420`` in
a different state. For example, after moving and pressing ``P``, the observed
bytes were ``B6 0D`` with direction 2; their low seven bits correspond to
column 54 and row 13, but the row byte did not have the high-bit marker required
by ``decode_world_pointer()``. Invoking ``0x84A0`` while preserving this raw
pointer reproduced the live viewport closely (0.953 grayscale correlation in
that capture). Rewriting it as a normalized direct-probe pointer produced a
different view. Treat gameplay pointer flags as state, not as universally
interchangeable coordinate bits.

The four directions have different measured view translations. The values
below were found by exact pixel overlap between adjacent cropped native
captures, not assumed from an isometric projection:

.. code-block:: text

   direction  row step (dx,dy)  column step (dx,dy)  upper-left world corner
       0          ( 8,  4)          ( 8, -4)             (0, 127)
       1          ( 8, -4)          (-8, -4)             (127, 127)
       2          (-8, -4)          (-8,  4)             (127, 0)
       3          (-8,  4)          ( 8,  4)             (0, 0)

For a capture centered at ``(row, column)``, the compositor places its pixels
at the sum of the measured row and column translations. It shifts the world
corner offsets to nonnegative canvas coordinates, then overlays the 232-by-116
captures. Every overlapping pixel must be identical; if any overlap differs,
composition fails instead of blending or guessing. The four orientations are
composed separately because their projections and pixel translations differ.

The regular capture schedule uses row and column positions ``0, 16, 32, ..., 112,
127``, including both ends of each map axis. A 16-cell move translates a view
by 128 pixels horizontally and 64 vertically; the 232-by-116 captures overlap
by 104-by-52 pixels along either axis. The extractor also scans a 17-by-17
patch at one-cell spacing around the measured upper-left world corner and
includes the startup pointer coordinate. Together with two adjacent
calibration views, it invokes the native renderer for 369 locations per
direction. The final centering step adds background padding around the
complete mosaic; it does not crop or redraw map pixels.

All four generated views were checked for a continuous outer boundary. The
visible wall pixels come from native renderer captures; stitching does not
invent or fill in boundary geometry.

The map at ``0xFFFF`` reads ``0x00`` while the other three map corners read
``0x3F`` in the tested runtime. Because ``0xFFFF`` is outside the tape's CODE
payload, that corner value must not be presented as a byte stored in
``ANTATTCK.TAP``. The generated images preserve the values and boundaries
actually supplied to the renderer; they do not fill missing walls with
synthetic pixels.

Generated maps
--------------

.. image:: ../_static/images/ant-attack-map-direction-0.png
   :alt: Sprite-free Ant Attack city overview rendered facing direction 0
   :width: 100%

.. image:: ../_static/images/ant-attack-map-direction-1.png
   :alt: Sprite-free Ant Attack city overview rendered facing direction 1
   :width: 100%

.. image:: ../_static/images/ant-attack-map-direction-2.png
   :alt: Sprite-free Ant Attack city overview rendered facing direction 2
   :width: 100%

.. image:: ../_static/images/ant-attack-map-direction-3.png
   :alt: Sprite-free Ant Attack city overview rendered facing direction 3
   :width: 100%

Repeatable extraction
---------------------

Run the extractor from the repository root with Python 3, Java 21 or newer,
and Pillow installed (``python3 -m pip install Pillow``):

.. code-block:: console

   python3 scripts/map_extractors/ant_attack.py

The default tape is ``ANTATTCK.TAP``. The four PNGs are written to
``docs/_static/images/ant-attack-map-direction-0.png`` through
``ant-attack-map-direction-3.png``. Use ``--tape``, ``--output``, or
``--boot-wait`` to choose another tape, output prefix, or autoload delay.

The script starts a local JSpeccy MCP server, loads the tape, enters the game,
then reads the startup pointer and all 16 KiB at ``0xC000`` in bounded
256-byte memory reads. This read happens after the game's startup sequence;
the tape/runtime differences described above are therefore part of the
captured baseline. Each call to ``0x84A0`` is followed by 16 bounded reads of
the 4 KiB renderer buffer at ``0xA000``. The extractor captures 369 native
views per direction: the 81-point grid at coordinates ``0, 16, 32, ..., 112,
127``, the 17-by-17 one-cell-spaced corner scan, the startup pointer
coordinate ``(109, 57)``, and two adjacent calibration views. The corner scan
is positioned from the measured projection vectors.

The measured translations place captures on one canvas per direction. Every
overlap must match exactly or extraction stops. Before writing the PNGs, the
script rereads the map and checks that rendering did not change the in-memory
baseline; this check does not establish that the baseline is byte-for-byte
identical to the original tape after gameplay has started.