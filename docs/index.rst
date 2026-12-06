.. JSpeccy Documentation
   ================

.. _index:

Welcome to the **JSpeccy** Documentation
=======================================

**JSpeccy** is a multiplatform Sinclair ZX Spectrum emulator written in Java.
This documentation covers installing and running the emulator, building it from
source, and using the headless **Model Context Protocol (MCP)** server that lets
AI assistants such as Claude Desktop and the JetBrains IDE drive the emulator for
writing, debugging, and testing ZX Spectrum programs.

.. card-grid::
   :card-width: 1

   .. card:: :octicon:`rocket;` Getting Started
      :link: 01_getting_started/index
      :link-type: doc

      Install and run the emulator and the MCP server.

   .. card:: :octicon:`code;` Development
      :link: 02_development/index
      :link-type: doc

      Build from source, understand the layout, and debug.

   .. card:: :octicon:`beaker;` Testing
      :link: 03_testing/index
      :link-type: doc

      Strategy, unit tests, and integration tests.

   .. card:: :octicon:`package;` Deployment
      :link: 04_deployment/index
      :link-type: doc

      Release process and GitHub Pages.

.. toctree::
   :maxdepth: 2
   :caption: Documentation
   :hidden:

   01_getting_started/index
   02_development/index
   03_testing/index
   04_deployment/index
   05_operations/index
   06_reference/index
   07_how_to_guides/index
   architecture/index
   reverse-engineering/index
