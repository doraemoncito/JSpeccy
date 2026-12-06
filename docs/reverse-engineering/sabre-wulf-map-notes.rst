Sabre Wulf map reverse-engineering notes
========================================

.. _sabre-wulf-map-notes:

These notes record an investigation and reproducible map extraction of the
supplied 48K ``SABREWULF.SNA`` snapshot. They are evidence for this snapshot,
not a general ZX Spectrum map format or an emulator feature. Recheck the
addresses and assumptions against the exact input before reusing them.
No external map, walkthrough, or game asset was used to produce the map image
included below.

The MCP server exposes generic memory, execution, tracing, and screen tools;
it does not expose a Sabre Wulf-specific map command. See the
:ref:`complete MCP tool reference <mcp-server-reference>` for the tool inventory
and headless-mode caveats.

Confirmed snapshot structure
----------------------------

The supplied file is a 48K SNA snapshot (49,179 bytes). In this snapshot:

* A 256-byte room-index table begins at ``0x6066`` and ends at ``0x6165``.
  Its entries are consumed in row-major order as a 16-by-16 grid. The values
  range from 0 through 47, with 45 distinct room IDs present in this grid.
* A little-endian 16-bit pointer table begins at ``0x6166`` and contains 48
  entries. The pointer for room ID *n* is at ``0x6166 + 2*n``. The first grid
  entry is ID 0, whose descriptor pointer is ``0x6200``.
* A bounded scan of the 48 pointed-to lists found a zero terminator in each;
  the lists contain 13--26 command pairs. The ID-0 list at ``0x6200`` contains
  18 pairs and its terminator begins at offset ``0x48``.

Disassembly at ``0xBBF7`` confirms the list format. The routine reads a
little-endian 16-bit word from ``HL`` into ``DE``. If that word is zero, it
returns. Otherwise it reads the next 16-bit word, loads it into ``HL``, and
calls a helper at ``0xBC0B``; it then resumes parsing the list. Thus each
command is two 16-bit words, and a zero first word terminates a descriptor.
For room ID 0, the first pair is ``0x7C0C, 0x1000``. The helper's complete
algorithm and the semantic meaning of every command word have not been fully
disassembled; treat those interpretations as open questions.

Observed memory map
-------------------

The diagram orders the address ranges from low to high. Exact table and
screen-memory bounds are shown where verified; the remaining RAM is not fully
classified. The descriptor at ``0x6200`` is the observed room-ID-0 example,
not evidence that every descriptor occupies one contiguous block. The stack
addresses at the top are temporary setup used for the renderer probe, not
snapshot assets.

.. mermaid::

   flowchart TB
      ROM["ROM 0x0000–0x3FFF<br/>Bootstrap entry: 0x0072 (RETN)"]
      BITMAP["0x4000–0x57FF<br/>Screen bitmap (6,144 bytes)"]
      ATTRS["0x5800–0x5AFF<br/>Screen colour attributes (768 bytes)"]
      PRETABLE["0x5B00–0x6065<br/>Other RAM; not classified here"]
      GRID["0x6066–0x6165<br/>Room-ID grid (256 bytes; 16 × 16)"]
      POINTERS["0x6166–0x61C5<br/>48 little-endian descriptor pointers"]
      GAP["0x61C6–0x61FF<br/>Unclassified RAM"]
      ROOM0["0x6200–0x6249<br/>Observed room-ID-0 descriptor<br/>18 command pairs; zero terminator at 0x6248"]
      GAMEDATA["0x624A–0xBBF6<br/>Other RAM; complete asset/code extents not mapped"]
      RENDERER["0xBBF7<br/>Room-list renderer entry"]
      HELPER["0xBC0B<br/>Drawing helper entry"]
      REMAINDER["0xBC0C–0xFFFB<br/>Remaining RAM; not classified here"]
      STACKRET["0xFFFC–0xFFFD<br/>Temporary probe: return address 0xBBF7"]
      SENTINEL["0xFFFE–0xFFFF<br/>Temporary zero return sentinel"]

      ROM -->|increasing addresses| BITMAP
      BITMAP --> ATTRS --> PRETABLE --> GRID --> POINTERS --> GAP --> ROOM0
      ROOM0 --> GAMEDATA --> RENDERER --> HELPER --> REMAINDER --> STACKRET --> SENTINEL
      GRID -. "indexes" .-> POINTERS
      POINTERS -. "points to descriptor" .-> ROOM0
      ROOM0 -. "descriptor address passed in HL" .-> RENDERER

The 48 pointer-table values are the source of each descriptor address. The
extractor validates all 48 pointer values and reads, validates, and renders
the 45 distinct room IDs referenced by the grid; the three unreferenced
descriptors are not render-tested. Do not infer that other descriptors or code
occupy the unclassified ranges in any particular layout. The earlier bounded
probe places ``0xBBF7`` at ``0xFFFC`` for the ROM ``RETN`` at ``0x0072`` to
enter the renderer, with a zero sentinel at ``0xFFFE``.

Renderer call and observed screen writes
----------------------------------------

The candidate room-rendering entry is ``0xBBF7`` and expects ``HL`` to point at
a room descriptor. The 48K snapshot loader first enters the ROM ``RETN`` at
``0x0072``. To test the candidate without changing the original snapshot, a
temporary copy was prepared with ``HL=0x6200``, ``SP=0xFFFC``, and ``0xBBF7``
on the stack for ``RETN`` to enter. Screen memory ``0x4000`` through
``0x5AFF`` was cleared, and a zero return sentinel was placed at ``0xFFFE``.

The generic ``step`` operation advanced complete frames. Screen RAM changed
from its cleared state during execution. After four stepped frames, the CPU had
advanced into the 48K ROM with ``SP=0x0000``, consistent with the renderer
encountering the zero descriptor terminator, returning through the sentinel at
address zero, and execution continuing in ROM. A breakpoint set at zero did
not visibly halt this frame-stepping run, so the register and memory
observations—not breakpoint delivery—are the evidence for this test. The
original ``SABREWULF.SNA`` was not modified.

The test confirms a viable bounded invocation for the first descriptor, not
every renderer precondition. A different game state, model, or snapshot
revision may require different setup. ``step`` advances a whole frame, not one
Z80 instruction; the headless ``start`` tool currently fails with a null-screen
error. See the MCP reference for details and related caveats.

Map image geometry
------------------

The experiment captured a 320-by-240 emulator frame and used the crop at
``(x=32, y=40)`` with dimensions 256 by 176 pixels for each room. This removes
the surrounding frame and unused rows above the room area in the observed
output. A 16-by-16 composition at those tile dimensions is 4096 by 2816 pixels.
These are experiment-specific image dimensions, not universal Spectrum
screen or game-map dimensions.

Repeatable extraction
---------------------

The extractor is ``scripts/map_extractors/sabre_wulf.py``. It loads the
supplied snapshot through the generic JSpeccy MCP tools, reads the 256-byte
room grid and 48-entry pointer table from that snapshot, validates each unique
room descriptor's zero terminator, and invokes ``0xBBF7`` with the descriptor
pointer in ``HL``. Before each room it restores the original snapshot and
clears screen memory; this prevents machine state from one render affecting
the next. The cropped rooms are then placed according to the snapshot's
row-major grid. The MCP call uses ``SP=0xFE00`` for its temporary call stack.
No external map data or pre-rendered image is used as input.

Run from the repository root with Python 3, Java 21 or newer, and Pillow
installed (``python3 -m pip install Pillow``):

.. code-block:: console

   python3 scripts/map_extractors/sabre_wulf.py

The default snapshot and output are ``SABREWULF.SNA`` and
``docs/_static/images/sabre-wulf-map-from-snapshot.png``. Use ``--snapshot``
or ``--output`` to select other paths. To render only selected rooms for a
quick check, pass IDs such as ``--rooms 0 0x2f``; cells whose IDs were not
rendered remain black in the output. The complete map renders each distinct
room ID actually referenced by the 256 grid cells.

.. mermaid::

   flowchart LR
      SNA["48K SNA snapshot"] --> Grid["256 room IDs at 0x6066"]
      Grid -->|"ID 0..47"| Pointers["48 little-endian pointers at 0x6166"]
      Pointers --> Descriptor["Two-word command list"]
      Descriptor -->|"HL = descriptor pointer"| Renderer["Entry routine 0xBBF7"]
      Renderer --> Helper["Drawing helper 0xBC0B"]
      Helper --> Screen["Screen RAM 0x4000..0x5AFF"]
      Screen --> Frame["320 x 240 captured frame"]
      Frame --> Crop["Crop x=32, y=40; 256 x 176"]
      Crop --> Compose["16 x 16 map; 4096 x 2816"]

.. mermaid::

   sequenceDiagram
      participant A as Analysis agent
      participant M as JSpeccy MCP
      participant Z as Z80 and memory
      A->>M: Load temporary patched SNA copy
      M->>Z: Restore snapshot; ROM RETN at 0x0072
      Z->>Z: RETN enters 0xBBF7 with HL at descriptor
      loop Until a zero first word
         Z->>Z: Parse a pair and call 0xBC0B
         Z->>Z: Write room pixels to screen RAM
      end
      Z->>Z: Return through zero sentinel
      A->>M: Read CPU state and capture screen image

.. figure:: ../_static/images/sabre-wulf-map-from-snapshot.png
   :alt: Sixteen-by-sixteen Sabre Wulf room map reconstructed from the supplied snapshot
   :width: 100%
   :align: center

   Snapshot-derived map artifact (4096 by 2816 pixels). This image is included
   as an illustration of the result; use the SNA snapshot, not this image, as
   the source when repeating the reconstruction.

Reproduction checklist
----------------------

#. Preserve the original snapshot and confirm that the loaded machine is the
   expected 48K model. Keep all probes and intermediate images in a separate
   temporary directory.
#. Read the 256 grid bytes at ``0x6066`` and check their bounds and frequency.
   Read the pointer table at ``0x6166`` and validate each little-endian address
   before following it.
#. Disassemble ``0xBBF7`` and its helper(s) for the actual snapshot. Verify the
   input registers, two-word list format, zero terminator, stack return, and
   screen-memory writes rather than trusting these notes as an ABI.
#. Render one descriptor from a clean baseline first. Observe a bounded number
   of frames, inspect ``get_cpu_state`` and screen memory, and stop if the
   routine does not make progress or return. Do not depend on ``start`` in the
   current headless MCP server.
#. Capture the frame with ``get_screen_image`` and validate the crop against
   the actual room content. Only then render each distinct descriptor, place
   its tile at every matching grid index, and compose the full image.
#. Validate the PNG signature, dimensions, tile count, and output path. Record
   any assumptions that could not be verified and leave the source snapshot
   untouched.

The available evidence does not include a second snapshot or another game
revision. The renderer helper has not been exhaustively disassembled, and the
crop should be rechecked if the emulator display geometry or snapshot changes.

Suggested prompt for an AI agent
--------------------------------

The following prompt is intended to be adapted with the absolute path to the
snapshot and the desired output path:

.. code-block:: text

   Reconstruct the complete room map from the supplied ZX Spectrum snapshot
   at [absolute path to SABREWULF.SNA], using the JSpeccy MCP server and local
   analysis only. Save the finished PNG to
   [absolute path to SABREWULF-map-from-snapshot.png].

   Do not use the Internet, external maps, walkthroughs, screenshots, ROM
   patches, or previously generated map images as source material. Do not
   change the original snapshot. Do not add a Sabre Wulf-specific MCP tool or
   hardcoded game addresses to JSpeccy; use generic emulator/debugging
   capabilities. If a generic capability is genuinely missing, explain the
   limitation first and, if implementation is necessary, add a reusable
   emulator feature with regression tests rather than a title-specific one.

   Treat the following as leads to verify on the loaded snapshot: the 16x16
   row-major room-ID table may begin at 0x6066, its pointer table may begin at
   0x6166, and the room renderer may be entered at 0xBBF7 with HL pointing to
   a descriptor. Inspect the bytes and disassemble the candidate code; confirm
   the descriptor format, register inputs, helper calls, termination, stack
   behavior, and writes to screen memory before rendering the map.

   Use bounded execution and a clean baseline for each distinct room. The MCP
   `step` tool advances a whole frame rather than a single Z80 instruction;
   the headless `start` tool currently fails because no GUI screen is attached.
   Preserve the source snapshot and use temporary copies for any register or
   stack setup. Capture rendered frames through the MCP image tool, determine
   the crop from the actual output, deduplicate identical room descriptors,
   and assemble tiles according to the verified grid table.

   Validate the final PNG by reopening it and checking that it has the expected
   complete grid, all distinct rooms, no repeated border bands, and dimensions
   derived from the verified tile crop. Report the exact output path, pixel
   dimensions, number of unique room tiles, checks performed, and any
   unresolved assumptions. Do not claim completion if the candidate routine
   did not return or the rendered tiles were not validated.
