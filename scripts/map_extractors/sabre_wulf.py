#!/usr/bin/env python3
"""Extract the Sabre Wulf room map from a snapshot through JSpeccy MCP."""

import argparse
import base64
import sys
from io import BytesIO
from pathlib import Path

from PIL import Image

from mcp_client import McpClient


ROOT = Path(__file__).resolve().parents[2]
ROOM_GRID_ADDRESS = 0x6066
ROOM_GRID_SIZE = 16 * 16
ROOM_POINTERS_ADDRESS = 0x6166
ROOM_POINTER_COUNT = 48
RENDERER_ADDRESS = 0xBBF7
SCREEN_MEMORY_ADDRESS = 0x4000
SCREEN_MEMORY_SIZE = 6912
SCREEN_CAPTURE_SIZE = (320, 240)
ROOM_CROP = (32, 40, 288, 216)
ROOM_WIDTH = ROOM_CROP[2] - ROOM_CROP[0]
ROOM_HEIGHT = ROOM_CROP[3] - ROOM_CROP[1]
RENDER_STACK_POINTER = 0xFE00


def parse_room_id(value):
    """Parse a decimal or hexadecimal room ID and validate its pointer-table range."""
    try:
        room_id = int(value, 0)
    except ValueError as error:
        raise argparse.ArgumentTypeError("room IDs must be decimal or 0x-prefixed hex") from error
    if not 0 <= room_id < ROOM_POINTER_COUNT:
        raise argparse.ArgumentTypeError(f"room IDs must be between 0 and {ROOM_POINTER_COUNT - 1}")
    return room_id


def read_bytes(client, address, length):
    """Read an exact byte range from the loaded Spectrum snapshot through MCP."""
    result = client.tool("read_memory", {"address": f"0x{address:04X}", "length": str(length)})
    data = bytes.fromhex(result.get("data", ""))
    if len(data) != length:
        raise RuntimeError(f"Expected {length} bytes at 0x{address:04X}, received {len(data)}")
    return data


def decode_room_layout(grid_data, pointer_data):
    """Validate the room-ID grid and decode its little-endian descriptor pointers."""
    expected_pointer_bytes = ROOM_POINTER_COUNT * 2
    if len(grid_data) != ROOM_GRID_SIZE:
        raise ValueError(f"Expected a {ROOM_GRID_SIZE}-byte room grid")
    if len(pointer_data) != expected_pointer_bytes:
        raise ValueError(f"Expected {expected_pointer_bytes} pointer-table bytes")
    invalid_ids = sorted(set(grid_data) - set(range(ROOM_POINTER_COUNT)))
    if invalid_ids:
        raise ValueError(f"Room grid contains IDs outside the pointer table: {invalid_ids}")

    pointers = tuple(
        int.from_bytes(pointer_data[offset:offset + 2], "little")
        for offset in range(0, expected_pointer_bytes, 2)
    )
    invalid_pointers = [pointer for pointer in pointers if not 0x4000 <= pointer <= 0xFFFF]
    if invalid_pointers:
        raise ValueError(f"Room pointer table contains invalid addresses: {invalid_pointers}")
    return bytes(grid_data), pointers


def read_room_layout(client):
    """Read and validate the room grid and descriptor pointer table from the snapshot."""
    grid_data = read_bytes(client, ROOM_GRID_ADDRESS, ROOM_GRID_SIZE)
    pointer_data = read_bytes(client, ROOM_POINTERS_ADDRESS, ROOM_POINTER_COUNT * 2)
    return decode_room_layout(grid_data, pointer_data)


def parse_room_descriptor(descriptor_data, address):
    """Parse a descriptor's two-word commands until its zero first-word terminator."""
    commands = []
    offset = 0
    while offset + 2 <= len(descriptor_data):
        command = int.from_bytes(descriptor_data[offset:offset + 2], "little")
        if command == 0:
            return commands
        if offset + 4 > len(descriptor_data):
            break
        value = int.from_bytes(descriptor_data[offset + 2:offset + 4], "little")
        commands.append((command, value))
        offset += 4
    raise ValueError(f"Room descriptor at 0x{address:04X} has no bounded zero terminator")


def read_room_descriptor(client, address):
    """Read and parse one bounded descriptor list from its snapshot-derived address."""
    length = min(256, 0x10000 - address)
    descriptor_data = read_bytes(client, address, length)
    return parse_room_descriptor(descriptor_data, address)


def capture_room(client, snapshot_path, room_id, descriptor_address):
    """Restore the snapshot, render one descriptor through MCP, and return its room crop."""
    client.tool("load_snapshot", {"file_path": str(snapshot_path)})
    client.tool("pause")
    # Clear the bitmap and attributes so no pixels from a prior room remain visible.
    client.tool("write_memory", {
        "address": f"0x{SCREEN_MEMORY_ADDRESS:04X}",
        "data": "00" * SCREEN_MEMORY_SIZE,
    })
    render = client.tool("invoke_subroutine", {
        "address": f"0x{RENDERER_ADDRESS:04X}",
        "af": "",
        "bc": "",
        "de": "",
        "hl": f"0x{descriptor_address:04X}",
        "ix": "",
        "iy": "",
        "sp": f"0x{RENDER_STACK_POINTER:04X}",
        "stack_args": "",
        "max_instructions": "100000",
    })
    if not render.get("returned"):
        raise RuntimeError(f"Renderer did not return for room {room_id}: {render}")

    screen_result = client.tool("get_screen_image")
    screen_data = base64.b64decode(screen_result["data"], validate=True)
    with Image.open(BytesIO(screen_data)) as screen:
        screen = screen.convert("RGB")
        if screen.size != SCREEN_CAPTURE_SIZE:
            raise RuntimeError(f"Unexpected screen dimensions: {screen.width}x{screen.height}")
        # Crop the room and omit the Spectrum border and the unused upper screen area.
        return screen.crop(ROOM_CROP)


def build_map(grid, rooms, output_path):
    """Place each captured room at its row-major position and save a PNG map."""
    expected_ids = set(grid)
    if not set(rooms).issubset(expected_ids):
        raise ValueError("Rendered rooms include IDs that are not present in the room grid")
    if any(image.size != (ROOM_WIDTH, ROOM_HEIGHT) for image in rooms.values()):
        raise ValueError("All room captures must match the verified room crop dimensions")

    map_image = Image.new("RGB", (16 * ROOM_WIDTH, 16 * ROOM_HEIGHT), (0, 0, 0))
    for cell_index, room_id in enumerate(grid):
        if room_id in rooms:
            row, column = divmod(cell_index, 16)
            map_image.paste(rooms[room_id], (column * ROOM_WIDTH, row * ROOM_HEIGHT))
    output_path.parent.mkdir(parents=True, exist_ok=True)
    map_image.save(output_path, format="PNG")


def main():
    """Parse options, extract each requested unique room, and assemble the map image."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--snapshot", type=Path, default=ROOT / "SABREWULF.SNA",
                        help="Sabre Wulf snapshot (default: %(default)s)")
    parser.add_argument("--output", type=Path,
                        default=ROOT / "docs/_static/images/sabre-wulf-map-from-snapshot.png",
                        help="PNG map output (default: %(default)s)")
    parser.add_argument("--rooms", nargs="+", type=parse_room_id, metavar="ID",
                        help="render only these room IDs; other map cells remain black")
    args = parser.parse_args()
    if not args.snapshot.is_file():
        parser.error(f"snapshot not found: {args.snapshot}")

    snapshot_path = args.snapshot.resolve()
    rooms = {}
    client = None
    try:
        client = McpClient()
        client.tool("load_snapshot", {"file_path": str(snapshot_path)})
        client.tool("pause")
        grid, pointers = read_room_layout(client)
        map_room_ids = list(dict.fromkeys(grid))
        room_ids = list(dict.fromkeys(args.rooms if args.rooms is not None else map_room_ids))
        absent_ids = sorted(set(room_ids) - set(map_room_ids))
        if absent_ids:
            raise ValueError(f"Requested room IDs do not occur in the map grid: {absent_ids}")

        for index, room_id in enumerate(room_ids, start=1):
            descriptor_address = pointers[room_id]
            commands = read_room_descriptor(client, descriptor_address)
            if not commands:
                raise ValueError(f"Room {room_id} at 0x{descriptor_address:04X} has no commands")
            rooms[room_id] = capture_room(client, snapshot_path, room_id, descriptor_address)
            print(f"Rendered {index}/{len(room_ids)} room(s)", file=sys.stderr)

        output_path = args.output.resolve()
        build_map(grid, rooms, output_path)
        print(f"Saved {len(rooms)} unique room(s) to {output_path}")
        return 0
    except (OSError, RuntimeError, TimeoutError, ValueError, KeyError) as error:
        print(f"Map extraction failed: {error}", file=sys.stderr)
        return 1
    finally:
        if client is not None:
            client.close()


if __name__ == "__main__":
    raise SystemExit(main())