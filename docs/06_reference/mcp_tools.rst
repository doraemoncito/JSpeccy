MCP server and tool reference
=============================

.. _mcp-server-reference:

JSpeccy includes an optional, headless `Model Context Protocol (MCP)
<https://modelcontextprotocol.io/>`_ server. It lets an MCP-compatible assistant
inspect and control the ZX Spectrum emulator for program loading, debugging,
reverse engineering, and testing. This page describes the server currently
implemented in ``src/main/java``; it is a reference to the code, not a promise
that every operation has been verified on every hardware model or host.

Build and launch
----------------

The MCP implementation is included in the standard Maven build. Select the MCP
Spring profile at runtime using the ``mcp`` subcommand or
``--spring.profiles.active=mcp``::

   ./mvnw clean package
   java -jar target/jspeccy.jar mcp

The equivalent profile form is::

   java -jar target/jspeccy.jar --spring.profiles.active=mcp

The MCP sources and dependencies are included in the standard build. Selecting
the MCP Spring profile starts the headless server; without it, the application
starts the GUI. The server communicates using MCP JSON-RPC over standard input
and output (stdio), not HTTP. Its server name is ``jspeccy-mcp`` and the reported
server version is ``1.0.2``. It advertises the **tools** capability only; it
currently exposes no MCP resources or prompts. Closing the client's input stream
sends EOF and causes the server to close gracefully.

An MCP client should launch the JAR as a child process. For example, a client
configuration may use::

   {
     "mcpServers": {
       "jspeccy": {
         "command": "java",
         "args": ["-jar", "/absolute/path/to/target/jspeccy.jar", "mcp"]
       }
     }
   }

Use the absolute path to the built JAR and ensure Java is available to the
client process. Protocol messages use stdout; application diagnostics are
logged separately. Tool calls return JSON as text content, so clients should
inspect each tool's documented fields and any ``success`` or ``error`` fields
rather than assuming all results have the same shape.

Tool arguments are strings; each tool's schema identifies required properties.
``invoke_subroutine`` has optional ``trace_start`` and ``trace_length``
properties. No-argument tools use an empty input object. Addresses accept
decimal notation or a ``0x``-prefixed hexadecimal string. The tools operate on
the live emulator; loading snapshots, writing memory, changing models, and
running frames change its state. File-path tools access files available to the
local JSpeccy process, so use only a trusted MCP client and paths you intend
the process to access.

Tool inventory
--------------

There are 28 registered tools. ``step`` means one complete emulated frame, not
one Z80 instruction. Frame-count arguments accepted by ``press_key``,
``advance_frames``, and all three tracing tools are bounded to 1--1000 frames.

State inspection and display
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

.. list-table:: Read-only inspection and display tools
   :header-rows: 1
   :widths: 20 25 55

   * - Tool
     - Required arguments
     - Behavior
   * - ``get_cpu_state``
     - None
     - Returns the current Z80 ``PC``, ``SP``, ``HL``, ``DE``, ``BC``, ``AF``, ``IX``, ``IY``, ``I``, and ``R`` registers; flags; interrupt-enable state; halted state; interrupt mode; and selected Spectrum model.
   * - ``get_status``
     - None
     - Returns whether emulation is paused, the selected model, tape-playing and tape-ready flags, and the frame count.
   * - ``read_memory``
     - ``address``, ``length``
     - Reads a memory range and returns its bytes as hexadecimal. ``length`` is 1--256 bytes.
   * - ``get_screen_text``
     - None
     - Returns a 24-row by 32-column character grid. Each cell includes the character and its ink, paper, and bright attributes; display-page addressing is handled for supported models.
   * - ``get_screen_image``
     - None
     - Captures the current display as a base64-encoded PNG and returns the format, width, height, and encoded data. The tool returns the image data; the client decides whether and where to save it.

Memory, snapshots, tapes, and ROM
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

.. list-table:: State and media tools
   :header-rows: 1
   :widths: 20 25 55

   * - Tool
     - Required arguments
     - Behavior
   * - ``write_memory``
     - ``address``, ``data``
     - Writes the bytes represented by a hexadecimal string at the specified memory address. This is a direct machine-state mutation.
   * - ``load_snapshot``
     - ``file_path``
     - Loads a ``.sna``, ``.z80``, ``.szx``, or ``.sp`` snapshot. Emulation is stopped before the loaded machine state is applied.
   * - ``save_snapshot``
     - ``file_path``
     - Saves the current emulator state using the format selected by the ``.sna``, ``.z80``, ``.szx``, or ``.sp`` filename extension.
   * - ``load_tape``
     - ``file_path``
     - Ejects any currently loaded tape and inserts the specified tape image. The emulator's supported tape formats include TAP and TZX.
   * - ``play_tape``
     - None
     - Starts the loaded tape. It reports failure if no tape is ready or it is already playing; when paused, it also attempts to start emulation.
   * - ``stop_tape``
     - None
     - Stops tape playback without ejecting the tape.
   * - ``insert_rom``
     - ``file_path``
     - Inserts an Interface II ROM cartridge from the specified file, where supported by the selected Spectrum model.
   * - ``eject_rom``
     - None
     - Ejects the inserted Interface II ROM cartridge.
   * - ``is_rom_inserted``
     - None
     - Reports whether an Interface II ROM cartridge is currently inserted.

Emulation and input
~~~~~~~~~~~~~~~~~~~

.. list-table:: Execution and keyboard tools
   :header-rows: 1
   :widths: 20 25 55

   * - Tool
     - Required arguments
     - Behavior
   * - ``start``
     - None
     - Resumes continuous emulation.
   * - ``pause``
     - None
     - Stops continuous emulation and leaves the current machine state in place.
   * - ``reset``
     - None
     - Stops emulation and performs a soft Spectrum reset.
   * - ``step``
     - None
     - Executes and draws one full emulator frame through the normal frame path, including Z80 execution, ULA timing, tape, and sound. If the machine was running, it pauses it before stepping.
   * - ``advance_frames``
     - ``frames``
     - Advances 1--1000 frames without key input. It restores the prior running/paused state when finished.
   * - ``press_key``
     - ``key``, ``frames``
     - Holds a supported key while advancing 1--1000 frames, then releases it. Supported names are ``LEFT``, ``RIGHT``, ``UP``, ``DOWN``, ``SPACE``, ``ENTER``, or one ASCII letter/digit. The prior running/paused state is restored after the bounded run.
   * - ``set_model``
     - ``model``
     - Selects ``SPECTRUM16K``, ``SPECTRUM48K``, ``SPECTRUM128K``, or ``SPECTRUMPLUS3``. Changing models stops emulation, selects the hardware, resets the machine, and attempts to resume emulation; requesting the already-selected model leaves it unchanged.
   * - ``invoke_subroutine``
     - ``address``, ``af``, ``bc``, ``de``, ``hl``, ``ix``, ``iy``, ``sp``, ``stack_args``, ``max_instructions``; optional ``trace_start``, ``trace_length``
     - Runs a Z80 routine while paused, stopping at a temporary return sentinel or the instruction limit. Blank register overrides preserve current values; ``stack_args`` is a comma-separated list of words. Optional tracing selects a memory range (default ``0x4000`` for 6912 bytes; maximum 8192).

Breakpoints and tracing
~~~~~~~~~~~~~~~~~~~~~~~

.. list-table:: Debugging tools
   :header-rows: 1
   :widths: 20 30 50

   * - Tool
     - Required arguments
     - Behavior
   * - ``set_breakpoint``
     - ``address``
     - Sets a Z80 program-counter breakpoint at the specified address.
   * - ``clear_breakpoint``
     - ``address``
     - Clears the breakpoint at the specified address.
   * - ``get_breakpoint_hit``
     - None
     - Reports whether a breakpoint has been hit; when present, returns the address, opcode, and captured ``HL``, ``DE``, ``BC``, ``SP``, and ``IX`` values.
   * - ``trace_screen_writes``
     - ``key``, ``frames``
     - Traces writes to Spectrum screen memory while advancing 1--1000 frames with a key held. Use ``NONE`` to advance without input. Returns the total writes and up to 32 most frequent writing PCs, with the first write address and captured ``HL``, ``DE``, and ``BC`` values for each PC.
   * - ``trace_memory_reads``
     - ``key``, ``frames``, ``address``, ``length``
     - Traces reads from a selected memory range while advancing 1--1000 frames, with a supported key held or ``NONE``. The range must be within ``0x0000``--``0xFFFF`` and be no larger than 8192 bytes. Returns the read count and up to 32 most frequent reading PCs, including each PC's first matching address.
   * - ``trace_memory_writes``
     - ``key``, ``frames``, ``address``, ``length``
     - Traces writes to a selected memory range while advancing 1--1000 frames, with a supported key held or ``NONE``. The range must be within ``0x0000``--``0xFFFF`` and be no larger than 8192 bytes. Returns the write count and up to 32 most frequent writing PCs.

Operational caveats
-------------------

* ``read_memory`` and ``write_memory`` operate on emulated memory directly;
  avoid changing a live program's state unless that is intentional. Save a
  snapshot first when the current state matters.
* ``get_screen_image`` returns base64 data, not a filesystem path. Decode it in
  the MCP client or another local process to create a PNG file.
* Frame stepping is bounded execution through the normal frame path, not an
  instruction-level debugger. ``invoke_subroutine`` supports bounded direct
  calls while paused, but the server does not expose a general Z80 register
  setter.
* **Known headless limitation (verified during the map investigation):** calling
  ``start`` returned a null-screen error (``JSpeccyScreen.getZoom()`` with
  ``jscr == null``). ``step`` did work in the same headless server. ``set_model``
  and paused ``play_tape`` also call the continuous-start path, so they may be
  affected when they need to resume emulation. Treat these flows as requiring a
  fix and re-verification before relying on them in headless mode.

For a concrete example of using memory inspection, a bounded subroutine call,
screen capture, and snapshot isolation to extract a map, see
:doc:`Starquake room storage and rendering <starquake_rooms>`.
