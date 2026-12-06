#!/usr/bin/env python3
"""Extract Starquake's 256 room renders through the JSpeccy MCP server."""

import argparse
import base64
import sys
import tempfile
import time
from io import BytesIO
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

from mcp_client import McpClient


ROOT = Path(__file__).resolve().parents[2]
# Room captures contain the 256x144 playfield; the surrounding margins hold labels.
CELL_WIDTH = 256
CELL_HEIGHT = 144
ATLAS_LEFT = 36
ATLAS_TOP = 44
ATLAS_RIGHT = 12
ATLAS_BOTTOM = 12


def parse_room_id(value):
    """Parse a decimal or hexadecimal room ID and validate its byte range."""
    try:
        room_id = int(value, 0)
    except ValueError as error:
        raise argparse.ArgumentTypeError("room IDs must be decimal or 0x-prefixed hex") from error
    if not 0 <= room_id <= 0xFF:
        raise argparse.ArgumentTypeError("room IDs must be between 0x00 and 0xFF")
    return room_id


def capture_room(client, snapshot_path, room_id):
    """Restore the baseline, render one room, and return its cropped playfield."""
    client.tool("load_snapshot", {"file_path": str(snapshot_path)})
    # Clear the display RAM so remnants from a prior render cannot affect this room's capture.
    client.tool("write_memory", {"address": "0x4000", "data": "00" * 6912})
    # The selector holds the requested room ID; the renderer draws it into display memory.
    client.tool("write_memory", {"address": "0xD2C8", "data": f"{room_id:02X}00"})
    render = client.tool("invoke_subroutine", {
        "address": "0xA7FC",
        "af": "",
        "bc": "",
        "de": "",
        "hl": "",
        "ix": "",
        "iy": "",
        "sp": "",
        "stack_args": "",
        "max_instructions": "100000",
    })
    if not render.get("returned"):
        raise RuntimeError(f"Room 0x{room_id:02X} renderer did not return: {render}")

    screen_result = client.tool("get_screen_image")
    screen_data = base64.b64decode(screen_result["data"], validate=True)
    with Image.open(BytesIO(screen_data)) as screen:
        screen = screen.convert("RGB")
        if screen.width < 288 or screen.height < 216:
            raise RuntimeError(f"Unexpected screen dimensions: {screen.width}x{screen.height}")
        # Exclude the screen border and HUD, keeping only the room playfield.
        return screen.crop((32, 72, 288, 216))


def build_atlas(rooms, output_path):
    """Arrange rendered room images by hexadecimal ID and save the PNG atlas."""
    atlas = Image.new(
        "RGB",
        (ATLAS_LEFT + 16 * CELL_WIDTH + ATLAS_RIGHT,
         ATLAS_TOP + 16 * CELL_HEIGHT + ATLAS_BOTTOM),
        (0, 0, 0),
    )
    draw = ImageDraw.Draw(atlas)
    font = ImageFont.load_default()
    draw.text((8, 5), "Starquake 16x16 room atlas", fill=(220, 220, 220), font=font)
    for column in range(16):
        draw.text((ATLAS_LEFT + column * CELL_WIDTH + CELL_WIDTH // 2 - 3, 27),
                  f"{column:X}", fill=(180, 180, 180), font=font)
    for row in range(16):
        draw.text((15, ATLAS_TOP + row * CELL_HEIGHT + CELL_HEIGHT // 2 - 5),
                  f"{row:X}", fill=(180, 180, 180), font=font)
    for room_id, image in rooms.items():
        # Room IDs are arranged by hexadecimal nibbles: high nibble is row, low is column.
        x = ATLAS_LEFT + (room_id & 0x0F) * CELL_WIDTH
        y = ATLAS_TOP + (room_id >> 4) * CELL_HEIGHT
        atlas.paste(image, (x, y))

    output_path.parent.mkdir(parents=True, exist_ok=True)
    atlas.save(output_path, format="PNG")


def main():
    """Parse command-line options and extract the requested Starquake rooms."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--tape", type=Path, default=ROOT / "Starquake.tzx",
                        help="Starquake tape image (default: %(default)s)")
    parser.add_argument("--output", type=Path, default=ROOT / "Starquake-map.png",
                        help="PNG atlas output (default: %(default)s)")
    parser.add_argument("--rooms", nargs="+", type=parse_room_id, metavar="ID",
                        help="render only these room IDs (for a partial test atlas)")
    parser.add_argument("--boot-wait", type=float, default=8,
                        help="seconds to allow tape autoload before pausing (default: 8)")
    args = parser.parse_args()
    if args.boot_wait < 0:
        parser.error("--boot-wait must be non-negative")
    if not args.tape.is_file():
        parser.error(f"tape image not found: {args.tape}")

    room_ids = list(dict.fromkeys(args.rooms if args.rooms is not None else range(256)))
    rooms = {}
    client = None
    try:
        client = McpClient()
        client.tool("load_tape", {"file_path": str(args.tape.resolve())})
        # Let the tape's autoload finish before pausing and capturing a reusable baseline.
        time.sleep(args.boot_wait)
        client.tool("pause")
        # Preserve the extraction setup used when the renderer was identified.
        client.tool("write_memory", {"address": "0xDB24", "data": "C9"})

        with tempfile.TemporaryDirectory(prefix="jspeccy-starquake-", dir=ROOT / "target") as temp_dir:
            snapshot_path = Path(temp_dir) / "baseline.sna"
            client.tool("save_snapshot", {"file_path": str(snapshot_path)})
            # Restore the same machine state before each render to avoid state carrying between rooms.
            total = len(room_ids)
            for index, room_id in enumerate(room_ids, start=1):
                rooms[room_id] = capture_room(client, snapshot_path, room_id)
                if index % 16 == 0 or index == total:
                    print(f"Rendered {index}/{total} room(s)", file=sys.stderr)

        build_atlas(rooms, args.output.resolve())
        print(f"Saved {len(rooms)} room(s) to {args.output.resolve()}")
        return 0
    except (OSError, RuntimeError, TimeoutError, ValueError, KeyError) as error:
        print(f"Map extraction failed: {error}", file=sys.stderr)
        return 1
    finally:
        if client is not None:
            client.close()


if __name__ == "__main__":
    raise SystemExit(main())