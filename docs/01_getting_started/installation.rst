Installation
============

Requirements
------------

- Java **21** or newer (a JDK, not just a JRE).
- Maven **3.9+** — a Maven wrapper (``./mvnw``) is checked in, so you do not need
  a system-wide Maven install.

.. note::

   The MCP server uses the ``sphinxcontrib.mermaid`` rendering only in this
   documentation. The emulator itself has no Python or Mermaid dependency.

Build the graphical emulator
-----------------------------

From the repository root:

.. code-block:: bash

   # Build the runnable JAR
   ./mvnw clean package

   # Run the GUI
   java -jar target/jspeccy.jar

The build produces a standard Spring Boot JAR at ``target/jspeccy.jar``. It is
launched with ``java -jar`` rather than directly as ``./target/jspeccy.jar``.
The custom launcher scripts and Maven packaging hook were removed to simplify
the build; the JAR itself remains runnable through Java.

Build and run the MCP server
----------------------------

The MCP server is part of the standard production source tree
(``src/main/java``) and is included in the ordinary Maven build. Select the
MCP Spring profile when launching the server:

.. code-block:: bash

   # 1. Build the runnable JAR, including the MCP server
   ./mvnw clean package

   # 2. Launch the headless MCP stdio server
   java -jar target/jspeccy.jar --spring.profiles.active=mcp

The server prints a startup log line
``MCP server started. Waiting for requests on stdin...`` and then blocks, reading
JSON-RPC messages from standard input. It does **not** open a window.

.. warning::

   The ``mcp`` Spring profile is required to start the server:

   - The **Spring** profile (``--spring.profiles.active=mcp``) tells the running
     application to start the MCP server instead of the GUI.

   Forgetting it is the most common cause of "MCP server does not start".

MCP clients normally launch the server as a child process. For example, an MCP
client configuration can use:

.. code-block:: json

   {
     "mcpServers": {
       "jspeccy": {
         "command": "java",
         "args": [
           "-jar",
           "/absolute/path/to/target/jspeccy.jar",
           "--spring.profiles.active=mcp"
         ]
       }
     }
   }

Replace the JAR path with its absolute path on your machine. Ensure Java is
available on ``PATH``; the server communicates over stdin/stdout and stays
running while the client is connected.

Configuration
-------------

Settings are stored in ``JSpeccy.xml`` (generated from ``JSpeccy.xsd`` via JAXB)
and live in the user home directory. The MCP server loads the default settings
when it starts, so the emulator begins in a clean 48K state unless a snapshot is
loaded.
