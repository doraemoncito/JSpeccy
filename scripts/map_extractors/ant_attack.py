#!/usr/bin/env python3
"""Render Ant Attack's complete city as a continuous, sprite-free overview."""

import argparse
import sys
import time
from pathlib import Path

from PIL import Image, ImageChops, ImageOps

from mcp_client import McpClient


ROOT = Path(__file__).resolve().parents[2]
DEFAULT_TAPE = ROOT / "ANTATTCK.TAP"
DEFAULT_OUTPUT_PREFIX = ROOT / "docs/_static/images/ant-attack-map"
WORLD_POINTER_ADDRESS = 0xB420
MAP_DATA_ADDRESS = 0xC000
MAP_WIDTH = 128
MAP_HEIGHT = 128
MAP_SIZE = MAP_WIDTH * MAP_HEIGHT
MAP_READ_CHUNK = 256
LEVEL_MASK = 0x3F
NATIVE_RENDERER_ADDRESS = 0x84A0
SHADOW_BUFFER_ADDRESS = 0xA000
SHADOW_BUFFER_SIZE = 0x1000
SHADOW_BUFFER_DIMENSIONS = (256, 128)
SHADOW_BUFFER_CROP = (16, 12, 248, 128)
SHADOW_PAPER_COLOR = (194, 196, 188)
SHADOW_INK_COLOR = (6, 8, 0)
NATIVE_VIEW_SIZE = (
    SHADOW_BUFFER_CROP[2] - SHADOW_BUFFER_CROP[0],
    SHADOW_BUFFER_CROP[3] - SHADOW_BUFFER_CROP[1],
)
NATIVE_VIEW_SEARCH_RADIUS = 32
NATIVE_VIEW_STEP = 16
DENSE_CORNER_RADIUS = 16


def read_memory(client, address, length):
    """Read an exact byte range through MCP in bounded memory-read chunks."""
    if not 0 <= address <= 0xFFFF or length < 0 or address + length > 0x10000:
        raise ValueError("Memory range must fit in the 16-bit Spectrum address space")

    data = bytearray()
    while len(data) < length:
        chunk_length = min(MAP_READ_CHUNK, length - len(data))
        result = client.tool("read_memory", {
            "address": f"0x{address + len(data):04X}",
            "length": str(chunk_length),
        })
        chunk = bytes.fromhex(result.get("data", ""))
        if len(chunk) != chunk_length:
            raise RuntimeError(
                f"Expected {chunk_length} bytes at 0x{address + len(data):04X}, received {len(chunk)}"
            )
        data.extend(chunk)
    return bytes(data)


def decode_world_pointer(pointer_data):
    """Decode the game's packed world coordinates and their map-memory address."""
    if len(pointer_data) != 2:
        raise ValueError("The world pointer must contain exactly two bytes")
    column_byte, row_byte = pointer_data
    if not column_byte & 0x80 or not row_byte & 0x80:
        raise ValueError("The world pointer does not contain valid map coordinates")

    row = row_byte & 0x7F
    column = column_byte & 0x7F
    address = MAP_DATA_ADDRESS + row * MAP_WIDTH + column
    return row, column, address


def validate_map_data(data):
    """Validate the complete row-major map and its six-bit terrain masks."""
    if len(data) != MAP_SIZE:
        raise ValueError(f"Expected {MAP_SIZE} map bytes, received {len(data)}")
    invalid_values = sorted({value for value in data if value & ~LEVEL_MASK})
    if invalid_values:
        raise ValueError(f"Map contains values outside the six-bit terrain mask: {invalid_values}")
    return bytes(data)


def capture_native_view(client, row, column, direction):
    """Render one map location through Ant Attack's own viewport renderer."""
    if not 0 <= row < MAP_HEIGHT or not 0 <= column < MAP_WIDTH:
        raise ValueError("Map view coordinates must be within the 128-by-128 world")
    if direction not in range(4):
        raise ValueError("View direction must be between 0 and 3")

    client.tool("write_memory", {
        "address": f"0x{WORLD_POINTER_ADDRESS:04X}",
        "data": f"{column | 0x80:02X}{row | 0x80:02X}",
    })
    client.tool("write_memory", {
        "address": f"0x{WORLD_POINTER_ADDRESS + 2:04X}",
        "data": f"{direction:02X}",
    })
    render = client.tool("invoke_subroutine", {
        "address": f"0x{NATIVE_RENDERER_ADDRESS:04X}",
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
        raise RuntimeError(f"Native renderer did not return at row {row}, column {column}: {render}")

    shadow_data = read_memory(client, SHADOW_BUFFER_ADDRESS, SHADOW_BUFFER_SIZE)
    shadow = Image.frombytes("1", SHADOW_BUFFER_DIMENSIONS, shadow_data).convert("L")
    shadow = ImageOps.colorize(
        shadow, black=SHADOW_PAPER_COLOR, white=SHADOW_INK_COLOR
    )
    return shadow.crop(SHADOW_BUFFER_CROP)


def infer_native_translation(reference, shifted, search_radius=NATIVE_VIEW_SEARCH_RADIUS):
    """Find the exact screen offset of a neighboring native renderer capture."""
    if reference.size != shifted.size:
        raise ValueError("Native views must have identical dimensions to be aligned")
    if not 0 < search_radius < min(reference.size) // 2:
        raise ValueError("Native-view search radius must be positive and smaller than half a view")

    reference = reference.convert("RGB")
    shifted = shifted.convert("RGB")
    width, height = reference.size
    colors = reference.getcolors(maxcolors=width * height)
    background = max(colors, key=lambda item: item[0])[1]
    candidates = []
    for dy in range(-search_radius, search_radius + 1):
        top = max(0, dy)
        bottom = min(height, height + dy)
        for dx in range(-search_radius, search_radius + 1):
            left = max(0, dx)
            right = min(width, width + dx)
            reference_crop = reference.crop((left, top, right, bottom))
            shifted_crop = shifted.crop((left - dx, top - dy, right - dx, bottom - dy))
            if ImageChops.difference(reference_crop, shifted_crop).getbbox() is not None:
                continue

            crop_colors = reference_crop.getcolors(maxcolors=reference_crop.width * reference_crop.height)
            visible_pixels = sum(count for count, color in crop_colors if color != background)
            if visible_pixels < max(32, reference_crop.width * reference_crop.height // 1000):
                continue
            candidates.append((visible_pixels, reference_crop.width * reference_crop.height, dx, dy))

    if not candidates:
        raise ValueError("Neighboring native views have no exact pixel translation")
    best_score = max(candidate[:2] for candidate in candidates)
    best_offsets = {(dx, dy) for visible, area, dx, dy in candidates
                    if (visible, area) == best_score}
    if len(best_offsets) != 1:
        raise ValueError("Native view translation is ambiguous in the captured overlap")
    return best_offsets.pop()


def native_view_grid(step=NATIVE_VIEW_STEP):
    """Return regularly spaced world coordinates including both map boundaries."""
    if not isinstance(step, int) or step <= 0:
        raise ValueError("Native-view grid step must be a positive integer")
    positions = list(range(0, MAP_WIDTH, step))
    if positions[-1] != MAP_WIDTH - 1:
        positions.append(MAP_WIDTH - 1)
    return positions


def native_view_upper_left_corner(row_translation, column_translation):
    """Find the source-world corner that projects to the native map's upper left."""
    corners = ((0, 0), (0, MAP_WIDTH - 1), (MAP_HEIGHT - 1, 0),
               (MAP_HEIGHT - 1, MAP_WIDTH - 1))
    return min(
        corners,
        key=lambda coordinate: (
            native_view_offset(*coordinate, row_translation, column_translation)[1],
            native_view_offset(*coordinate, row_translation, column_translation)[0],
        ),
    )


def native_view_coordinates(step=NATIVE_VIEW_STEP, row_translation=None,
                            column_translation=None, focus_coordinate=None):
    """Return grid, calibration, corner, and optional live-pointer view locations."""
    if (row_translation is None) != (column_translation is None):
        raise ValueError("Both measured native-view translations are required")
    positions = native_view_grid(step)
    coordinates = {(row, column) for row in positions for column in positions}
    probe_row = MAP_HEIGHT // 2
    probe_column = MAP_WIDTH // 2
    coordinates.update({
        (probe_row, probe_column),
        (probe_row + 1, probe_column),
        (probe_row, probe_column + 1),
    })
    if row_translation is not None:
        corner_row, corner_column = native_view_upper_left_corner(
            row_translation, column_translation
        )
        row_start = max(0, corner_row - DENSE_CORNER_RADIUS)
        row_stop = min(MAP_HEIGHT, corner_row + DENSE_CORNER_RADIUS + 1)
        column_start = max(0, corner_column - DENSE_CORNER_RADIUS)
        column_stop = min(MAP_WIDTH, corner_column + DENSE_CORNER_RADIUS + 1)
        coordinates.update(
            (row, column)
            for row in range(row_start, row_stop)
            for column in range(column_start, column_stop)
        )
    if focus_coordinate is not None:
        row, column = focus_coordinate
        if not 0 <= row < MAP_HEIGHT or not 0 <= column < MAP_WIDTH:
            raise ValueError("Focus view coordinates must be within the 128-by-128 world")
        coordinates.add((row, column))
    return sorted(coordinates)


def native_view_offset(row, column, row_translation, column_translation):
    """Convert a world coordinate to its measured native-screen pixel offset."""
    if not 0 <= row < MAP_HEIGHT or not 0 <= column < MAP_WIDTH:
        raise ValueError("Map view coordinates must be within the 128-by-128 world")
    return (
        row * row_translation[0] + column * column_translation[0],
        row * row_translation[1] + column * column_translation[1],
    )


def compose_native_views(views, row_translation, column_translation):
    """Compose native captures and fail if any overlapping pixels disagree."""
    views = list(views)
    if not views:
        raise ValueError("At least one native view is required to build the city mosaic")

    world_corners = (
        native_view_offset(0, 0, row_translation, column_translation),
        native_view_offset(MAP_HEIGHT - 1, 0, row_translation, column_translation),
        native_view_offset(0, MAP_WIDTH - 1, row_translation, column_translation),
        native_view_offset(MAP_HEIGHT - 1, MAP_WIDTH - 1,
                           row_translation, column_translation),
    )
    minimum_x = min(x for x, _ in world_corners)
    maximum_x = max(x for x, _ in world_corners)
    minimum_y = min(y for _, y in world_corners)
    maximum_y = max(y for _, y in world_corners)
    canvas_size = (
        maximum_x - minimum_x + NATIVE_VIEW_SIZE[0],
        maximum_y - minimum_y + NATIVE_VIEW_SIZE[1],
    )
    first_view = views[0][2].convert("RGB")
    if first_view.size != NATIVE_VIEW_SIZE:
        raise ValueError(f"Native views must be {NATIVE_VIEW_SIZE[0]}x{NATIVE_VIEW_SIZE[1]} pixels")
    colors = first_view.getcolors(maxcolors=first_view.width * first_view.height)
    background = max(colors, key=lambda item: item[0])[1]
    canvas = Image.new("RGB", canvas_size, background)
    coverage = Image.new("L", canvas_size, 0)
    seen_coordinates = set()

    for row, column, source_view in views:
        if (row, column) in seen_coordinates:
            raise ValueError(f"Duplicate native view at row {row}, column {column}")
        seen_coordinates.add((row, column))
        view = source_view.convert("RGB")
        if view.size != NATIVE_VIEW_SIZE:
            raise ValueError(f"Native views must be {NATIVE_VIEW_SIZE[0]}x{NATIVE_VIEW_SIZE[1]} pixels")
        offset_x, offset_y = native_view_offset(
            row, column, row_translation, column_translation
        )
        left, top = offset_x - minimum_x, offset_y - minimum_y
        right, bottom = left + view.width, top + view.height
        bounds = (left, top, right, bottom)
        covered = coverage.crop(bounds)
        if covered.getbbox() is not None:
            difference = ImageChops.difference(canvas.crop(bounds), view)
            conflicting = Image.composite(difference, Image.new("RGB", view.size), covered)
            if conflicting.getbbox() is not None:
                raise RuntimeError(
                    f"Native view at row {row}, column {column} conflicts with existing overlap pixels"
                )
        canvas.paste(view, (left, top))
        coverage.paste(255, bounds)
    return canvas


def center_map_image(image):
    """Center visible map pixels while preserving the complete source canvas."""
    image = image.convert("RGB")
    colors = image.getcolors(maxcolors=image.width * image.height)
    background = max(colors, key=lambda item: item[0])[1]
    bounds = ImageChops.difference(
        image, Image.new("RGB", image.size, background)
    ).convert("L").getbbox()
    if bounds is None:
        return image

    left, top, right, bottom = bounds
    padding_x = max(left, image.width - right)
    padding_y = max(top, image.height - bottom)
    centered = Image.new(
        "RGB",
        (right - left + 2 * padding_x, bottom - top + 2 * padding_y),
        background,
    )
    centered.paste(image, (padding_x - left, padding_y - top))
    return centered


def create_city_overview(client, data, step=NATIVE_VIEW_STEP,
                         direction=0, focus_coordinate=None):
    """Capture a grid of native views and assemble their exact pixel mosaic."""
    validate_map_data(data)
    if direction not in range(4):
        raise ValueError("View direction must be between 0 and 3")

    probe_row = MAP_HEIGHT // 2
    probe_column = MAP_WIDTH // 2
    reference = capture_native_view(client, probe_row, probe_column, direction)
    next_row = capture_native_view(client, probe_row + 1, probe_column, direction)
    next_column = capture_native_view(client, probe_row, probe_column + 1, direction)
    row_translation = infer_native_translation(reference, next_row)
    column_translation = infer_native_translation(reference, next_column)
    coordinates = native_view_coordinates(
        step, row_translation, column_translation, focus_coordinate
    )
    captured_views = {
        (probe_row, probe_column): reference,
        (probe_row + 1, probe_column): next_row,
        (probe_row, probe_column + 1): next_column,
    }

    for row, column in coordinates:
        if (row, column) not in captured_views:
            captured_views[(row, column)] = capture_native_view(
                client, row, column, direction
            )
    return center_map_image(
        compose_native_views(
            [(row, column, view) for (row, column), view in captured_views.items()],
            row_translation,
            column_translation,
        )
    )


def create_city_overviews(client, data, step=NATIVE_VIEW_STEP, focus_coordinate=None):
    """Render independent full-city mosaics for all four native directions."""
    return {
        direction: create_city_overview(
            client, data, step, direction=direction,
            focus_coordinate=focus_coordinate,
        )
        for direction in range(4)
    }


def direction_output_paths(output_prefix):
    """Create one consistently named PNG path per native view direction."""
    output_prefix = Path(output_prefix)
    if output_prefix.suffix:
        output_prefix = output_prefix.with_suffix("")
    return {
        direction: output_prefix.with_name(
            f"{output_prefix.name}-direction-{direction}.png"
        )
        for direction in range(4)
    }


def start_game(client, tape_path, boot_wait):
    """Load the supplied tape, enter a game, and reach its initial city view."""
    client.tool("load_tape", {"file_path": str(tape_path)})
    if boot_wait:
        time.sleep(boot_wait)
    client.tool("pause")
    client.tool("press_key", {"key": "R", "frames": "50"})
    client.tool("press_key", {"key": "ENTER", "frames": "1"})
    client.tool("advance_frames", {"frames": "1000"})
    client.tool("press_key", {"key": "G", "frames": "50"})
    client.tool("press_key", {"key": "ENTER", "frames": "1"})
    client.tool("advance_frames", {"frames": "500"})
    client.tool("press_key", {"key": "SPACE", "frames": "1"})
    client.tool("advance_frames", {"frames": "500"})
    client.tool("pause")


def main():
    """Load Ant Attack through MCP and save its continuous city overview."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--tape", type=Path, default=DEFAULT_TAPE,
                        help="Ant Attack tape image (default: %(default)s)")
    parser.add_argument("--output", type=Path, default=DEFAULT_OUTPUT_PREFIX,
                        help="City overview filename prefix (each direction is suffixed; default: %(default)s)")
    parser.add_argument("--boot-wait", type=float, default=8,
                        help="seconds to allow tape autoload before starting (default: 8)")
    args = parser.parse_args()
    if args.boot_wait < 0:
        parser.error("--boot-wait must be non-negative")
    if not args.tape.is_file():
        parser.error(f"tape image not found: {args.tape}")

    client = None
    try:
        client = McpClient()
        start_game(client, args.tape.resolve(), args.boot_wait)
        pointer_data = read_memory(client, WORLD_POINTER_ADDRESS, 2)
        row, column, source_address = decode_world_pointer(pointer_data)
        map_data = validate_map_data(read_memory(client, MAP_DATA_ADDRESS, MAP_SIZE))
        images = create_city_overviews(client, map_data, focus_coordinate=(row, column))

        if read_memory(client, MAP_DATA_ADDRESS, MAP_SIZE) != map_data:
            raise RuntimeError("The native renderer changed the source world map")
        output_paths = direction_output_paths(args.output.resolve())
        for direction, image in images.items():
            output_path = output_paths[direction]
            output_path.parent.mkdir(parents=True, exist_ok=True)
            image.save(output_path, format="PNG")
        print(
            f"Saved {len(images)} full {MAP_WIDTH}x{MAP_HEIGHT} Ant Attack city maps "
            f"for directions {', '.join(map(str, images))} to "
            f"{output_paths[0].parent}; live pointer row={row}, column={column}, "
            f"source=0x{source_address:04X}; each direction includes a "
            f"{DENSE_CORNER_RADIUS + 1}x{DENSE_CORNER_RADIUS + 1} dense upper-left scan"
        )
        return 0
    except (OSError, RuntimeError, TimeoutError, ValueError, KeyError) as error:
        print(f"Map extraction failed: {error}", file=sys.stderr)
        return 1
    finally:
        if client is not None:
            client.close()


if __name__ == "__main__":
    raise SystemExit(main())