Introduction
============

JSpeccy is a multiplatform Sinclair ZX Spectrum emulator written in Java and
built with Spring Boot. It emulates a range of hardware models — 16K, 48K, 128K,
and +2/+3 — with contended memory, border effects, tape and snapshot support,
joysticks, the AY-3-8910 sound chip, Interface I/II, Multiface, and the ULA+
expansion.

Two ways to drive the emulator
------------------------------

JSpeccy can be used in two complementary ways:

.. tabs::

   .. tab:: Graphical emulator

      The default mode. Launch the Swing GUI, load a tape or snapshot, and play.
      This is the experience most users want.

   .. tab:: Headless MCP server

      A [Model Context Protocol](https://modelcontextprotocol.io/) stdio server
      that exposes the emulator to AI assistants. Claude Desktop, the JetBrains
      IDE, and similar tools can read registers, poke memory, load snapshots and
      tapes, set breakpoints, and capture the screen — all programmatically.

.. tip::

   The two modes are completely independent. The MCP server creates its own
   headless emulator instance and never touches the GUI, so you can run both at
   the same time.

What you can do with the MCP server
-----------------------------------

The MCP server registers **18 tools** across six categories:

.. list-table:: Tool categories
   :header-rows: 1
   :widths: 20 60

   * - Category
     - Tools
   * - CPU state
     - ``get_cpu_state``
   * - Memory
     - ``read_memory``, ``write_memory``
   * - Snapshots
     - ``load_snapshot``, ``save_snapshot``
   * - Tape & ROM
     - ``load_tape``, ``play_tape``, ``stop_tape``, ``insert_rom``, ``eject_rom``, ``is_rom_inserted``
   * - Emulator control
     - ``start``, ``pause``, ``reset``, ``step``, ``get_status``, ``set_breakpoint``, ``clear_breakpoint``, ``set_model``
   * - Screen capture
     - ``get_screen_text``, ``get_screen_image``

See the :doc:`tool reference </06_reference/mcp_tools>` for the full signature of
every tool.
