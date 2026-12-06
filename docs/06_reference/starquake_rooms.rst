Starquake room storage and rendering
====================================

This note describes how the room atlas in ``Starquake-map.png`` was extracted
from the repository's ``Starquake.tzx`` tape image using the JSpeccy MCP
server. It records the observed selector and renderer behavior; it does not
claim to reverse engineer the game's complete room-data encoding.

Room identifiers and storage
-----------------------------

The atlas covers the 256 room identifiers from ``0x00`` through ``0xFF``.
Its row is the identifier's high hexadecimal nibble and its column is the low
nibble: for example, room ``0x2A`` appears in row ``2``, column ``A``. The
labels around the atlas show those hexadecimal row and column values.

During extraction, the current room identifier was selected by writing its
low byte to ``0xD2C8`` and zero to ``0xD2C9``. This two-byte value is the
observed room selector, not a pointer to a room's graphic data. The room
graphics and related game data are supplied by the program loaded from the
tape; the exact underlying room-data table, compression, and per-room byte
layout were not established by this extraction.

.. image:: ../../Starquake-map.png
   :alt: All 256 Starquake rooms, arranged by hexadecimal room identifier
   :align: center

Rendering and atlas generation
-------------------------------

The game routine at ``0xA7FC`` was identified as the room renderer. With the
game loaded and paused in a valid rendering state, setting the selector and
invoking this routine renders the selected room into the Spectrum display.
The renderer was called through MCP rather than waiting for normal gameplay
to visit every room.

For each identifier, extraction restored the same pre-render emulator
snapshot, selected the room, invoked ``0xA7FC``, and captured the display.
Restoring the snapshot between calls avoids carrying display or game state
from one room render into the next. The captured 320-by-240 image was cropped
to ``x=32..287`` and ``y=72..215``: this removes the Spectrum's 32-pixel
side borders, the upper display area, and 24 blank pixels below the rendered
room. Each room image is 256 by 144 pixels; these images are placed directly
next to one another in the atlas, with no spacing between room cells.

The resulting atlas is a rendering of every numeric room ID, not a chart of
the game's movement connections or a decoded dump of its internal room data.

Repeatable extraction
---------------------

The checked-in extractor is ``scripts/map_extractors/starquake.py``. It starts
the local JSpeccy MCP server, loads ``Starquake.tzx``, pauses after the tape
autoload, saves a temporary baseline snapshot, and then restores that baseline
for each room before selecting and rendering it. The script asks MCP for each
screen image and assembles the cropped room captures into the atlas; it does
not use an external map or a hard-coded room layout.

Run it from the repository root with Python 3, Java 21 or newer, and Pillow
installed (``python3 -m pip install Pillow``):

.. code-block:: console

   python3 scripts/map_extractors/starquake.py

The default tape and output paths are ``Starquake.tzx`` and
``Starquake-map.png``. ``--tape`` and ``--output`` can override them. To test
only a few rooms, supply IDs such as ``--rooms 0x00 0xB5``; this intentionally
creates a partial atlas with unrendered cells left black. The tape autoload
wait defaults to eight seconds and can be changed with ``--boot-wait``.

The extraction setup also writes ``0xC9`` (Z80 ``RET``) at ``0xDB24`` before
saving the baseline, matching the renderer investigation. The purpose of that
patch has not been independently established, so it is specific to this
Starquake extraction and is not generalized to other games.

Starquake, Sabre Wulf, and Ant Attack have documented, emulator-verified map
extractors. Ant Attack is rendered as one continuous isometric city from its
tape-loaded 128-by-128 world data, rather than as a room atlas.