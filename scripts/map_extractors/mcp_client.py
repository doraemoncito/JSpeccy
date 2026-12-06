#!/usr/bin/env python3
"""Shared MCP client for JSpeccy map extractors."""

import json
import os
import selectors
import subprocess
import time
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]


class McpClient:
    def __init__(self):
        """Start the local MCP server and initialize a JSON-RPC session."""
        self.process = subprocess.Popen(
            [str(ROOT / "mvnw"), "-q", "spring-boot:run", "-Dspring-boot.run.arguments=mcp"],
            cwd=ROOT,
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL,
            bufsize=0,
        )
        self.selector = selectors.DefaultSelector()
        # MCP messages are newline-delimited; retain partial output between reads.
        self.selector.register(self.process.stdout, selectors.EVENT_READ)
        self.stdout_buffer = bytearray()
        self.request_id = 0
        try:
            self.request("initialize", {
                "protocolVersion": "2024-11-05",
                "capabilities": {},
                "clientInfo": {"name": "jspeccy-map-extractor", "version": "1.0"},
            })
            self.notify("notifications/initialized")
        except Exception:
            self.close()
            raise

    def request(self, method, params=None):
        """Send one JSON-RPC request and return its result before the timeout."""
        self.request_id += 1
        request_id = self.request_id
        message = {"jsonrpc": "2.0", "id": request_id, "method": method}
        if params is not None:
            message["params"] = params
        self.process.stdin.write(json.dumps(message).encode("utf-8") + b"\n")
        self.process.stdin.flush()

        deadline = time.monotonic() + 120
        while time.monotonic() < deadline:
            if self.process.poll() is not None:
                raise RuntimeError("JSpeccy MCP process exited before responding")
            if b"\n" in self.stdout_buffer:
                line, _, remainder = self.stdout_buffer.partition(b"\n")
                self.stdout_buffer = bytearray(remainder)
                try:
                    response = json.loads(line)
                except json.JSONDecodeError:
                    continue
                if response.get("id") != request_id:
                    continue
                if "error" in response:
                    raise RuntimeError(f"MCP request failed: {response['error']}")
                return response.get("result", {})
            if not self.selector.select(max(0, deadline - time.monotonic())):
                continue
            chunk = os.read(self.process.stdout.fileno(), 65536)
            if not chunk:
                raise RuntimeError("JSpeccy MCP closed its output before responding")
            self.stdout_buffer.extend(chunk)
        raise TimeoutError(f"Timed out waiting for MCP response to {method}")

    def notify(self, method):
        """Send a JSON-RPC notification that does not expect a response."""
        message = json.dumps({"jsonrpc": "2.0", "method": method})
        self.process.stdin.write(message.encode("utf-8") + b"\n")
        self.process.stdin.flush()

    def tool(self, name, arguments=None):
        """Call an MCP tool, decode its JSON result, and raise on tool errors."""
        response = self.request("tools/call", {"name": name, "arguments": arguments or {}})
        if response.get("isError"):
            raise RuntimeError(f"MCP tool {name} failed: {response}")
        content = response.get("content", [])
        if not content or "text" not in content[0]:
            raise RuntimeError(f"MCP tool {name} returned no text result")
        result = json.loads(content[0]["text"])
        if result.get("success") is False:
            raise RuntimeError(f"MCP tool {name} failed: {result.get('error', result)}")
        return result

    def close(self):
        """Close the MCP session and stop the server process if needed."""
        self.selector.close()
        if self.process.stdin and not self.process.stdin.closed:
            self.process.stdin.close()
        try:
            self.process.wait(timeout=15)
        except subprocess.TimeoutExpired:
            self.process.terminate()
            self.process.wait(timeout=5)
