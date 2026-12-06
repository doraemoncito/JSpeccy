"""Unit tests for Ant Attack map decoding and continuous overview rendering."""

import unittest
from pathlib import Path
from unittest.mock import Mock, call, patch

from PIL import Image, ImageChops, ImageDraw

from ant_attack import (
    MAP_DATA_ADDRESS,
    MAP_SIZE,
    MAP_WIDTH,
    NATIVE_VIEW_SIZE,
    SHADOW_BUFFER_ADDRESS,
    SHADOW_BUFFER_SIZE,
    SHADOW_INK_COLOR,
    SHADOW_PAPER_COLOR,
    capture_native_view,
    center_map_image,
    compose_native_views,
    create_city_overview,
    create_city_overviews,
    decode_world_pointer,
    direction_output_paths,
    infer_native_translation,
    native_view_coordinates,
    native_view_grid,
    native_view_upper_left_corner,
    read_memory,
    validate_map_data,
)


def native_pixel_sample(left=0, top=0):
    """Build a deterministic pixel field for testing translated native views."""
    image = Image.new("RGB", NATIVE_VIEW_SIZE)
    pixels = image.load()
    for y in range(image.height):
        for x in range(image.width):
            world_x, world_y = x + left, y + top
            pixels[x, y] = (
                world_x % 251,
                world_y % 251,
                (world_x * 7 + world_y * 13) % 253,
            )
    return image


class AntAttackMapTest(unittest.TestCase):
    """Verify the snapshot memory layout and continuous city overview."""

    def test_renders_a_complete_overview_for_each_native_direction(self):
        """Build independent full-map mosaics using all four native directions."""
        client = Mock()
        map_data = bytes(MAP_SIZE)
        expected = {
            direction: Image.new("RGB", (direction + 1, 1))
            for direction in range(4)
        }
        focus_coordinate = (109, 57)

        with patch(
            "ant_attack.create_city_overview",
            side_effect=lambda client, data, step, direction, focus_coordinate:
                expected[direction],
        ) as render:
            overviews = create_city_overviews(
                client, map_data, step=16, focus_coordinate=focus_coordinate
            )

        self.assertEqual(expected, overviews)
        self.assertEqual(
            [call(client, map_data, 16, direction=direction,
                  focus_coordinate=focus_coordinate)
             for direction in range(4)],
            render.call_args_list,
        )

    def test_names_outputs_separately_for_each_direction(self):
        """Derive four distinct PNG paths from the requested output prefix."""
        output_paths = direction_output_paths(Path("maps/city.png"))

        self.assertEqual(
            {
                direction: Path(f"maps/city-direction-{direction}.png")
                for direction in range(4)
            },
            output_paths,
        )

    def test_decodes_the_packed_world_pointer(self):
        """Translate the loaded game's DE coordinates into the map address."""
        self.assertEqual((109, 57, 0xF6B9), decode_world_pointer(bytes.fromhex("B9ED")))

    def test_rejects_invalid_world_pointer_flags(self):
        """Reject coordinates that the game's map lookup treats as out of bounds."""
        with self.assertRaisesRegex(ValueError, "valid map coordinates"):
            decode_world_pointer(bytes.fromhex("357C"))

    def test_validates_the_complete_six_bit_world_map(self):
        """Accept a full map buffer while rejecting wrong sizes and unsupported bits."""
        empty_map = bytes(MAP_SIZE)
        self.assertEqual(empty_map, validate_map_data(empty_map))
        with self.assertRaisesRegex(ValueError, "Expected 16384 map bytes"):
            validate_map_data(bytes(MAP_SIZE - 1))
        invalid_map = bytearray(MAP_SIZE)
        invalid_map[-1] = 0x40
        with self.assertRaisesRegex(ValueError, "six-bit terrain mask"):
            validate_map_data(invalid_map)

    def test_reads_large_ranges_in_mcp_supported_chunks(self):
        """Split long memory reads into exact 256-byte MCP requests."""
        first_chunk = bytes(range(256))
        second_chunk = bytes(range(44))
        client = Mock()
        client.tool.side_effect = [
            {"data": first_chunk.hex()},
            {"data": second_chunk.hex()},
        ]

        self.assertEqual(first_chunk + second_chunk, read_memory(client, MAP_DATA_ADDRESS, 300))
        self.assertEqual(["256", "44"], [call.args[1]["length"] for call in client.tool.call_args_list])

    def test_captures_the_stable_shadow_buffer_region(self):
        """Decode the native 1-bit buffer and keep its empirically stable area."""
        shadow = bytearray(SHADOW_BUFFER_SIZE)
        for x, y in ((16, 12), (247, 127)):
            shadow[y * 32 + x // 8] |= 0x80 >> (x % 8)
        client = Mock()
        client.tool.side_effect = [
            {},
            {},
            {"returned": True},
        ]

        with patch("ant_attack.read_memory", return_value=bytes(shadow)) as read:
            view = capture_native_view(client, MAP_WIDTH - 1, MAP_WIDTH - 1, 1)

        self.assertEqual(NATIVE_VIEW_SIZE, view.size)
        self.assertEqual((232, 116), view.size)
        self.assertEqual(SHADOW_INK_COLOR, view.getpixel((0, 0)))
        self.assertEqual(SHADOW_PAPER_COLOR, view.getpixel((1, 0)))
        self.assertEqual(SHADOW_INK_COLOR, view.getpixel((231, 115)))
        read.assert_called_once_with(client, SHADOW_BUFFER_ADDRESS, SHADOW_BUFFER_SIZE)
        calls = client.tool.call_args_list
        self.assertEqual(("write_memory", {"address": "0xB420", "data": "FFFF"}),
                         (calls[0].args[0], calls[0].args[1]))
        self.assertEqual(("write_memory", {"address": "0xB422", "data": "01"}),
                         (calls[1].args[0], calls[1].args[1]))
        self.assertEqual("0x84A0", calls[2].args[1]["address"])

    def test_rejects_coordinates_outside_the_world_before_mcp_calls(self):
        """Reject invalid view centers without changing emulator memory."""
        client = Mock()

        with self.assertRaisesRegex(ValueError, "within the 128-by-128 world"):
            capture_native_view(client, MAP_WIDTH, 0, 0)
        client.tool.assert_not_called()

    def test_finds_the_pixel_translation_between_neighboring_native_views(self):
        """Measure a view offset from pixels rather than assuming a projection."""
        reference = native_pixel_sample()
        shifted = native_pixel_sample(8, 4)

        self.assertEqual((8, 4), infer_native_translation(reference, shifted))

    def test_native_view_grid_includes_both_map_edges(self):
        """Place regular native captures across the complete source-world bounds."""
        self.assertEqual([0, 16, 32, 48, 64, 80, 96, 112, 127], native_view_grid(16))
        self.assertEqual(list(range(0, MAP_WIDTH, 16)) + [127], native_view_grid())
        with self.assertRaisesRegex(ValueError, "positive"):
            native_view_grid(0)

    def test_native_view_grid_covers_both_world_boundaries(self):
        """Schedule view centers along every map edge and across the full grid."""
        coordinates = set(native_view_coordinates())
        positions = native_view_grid()
        grid = {
            (row, column) for row in positions for column in positions
        }
        boundary_centers = (
            {(0, coordinate) for coordinate in positions}
            | {(MAP_WIDTH - 1, coordinate) for coordinate in positions}
            | {(coordinate, 0) for coordinate in positions}
            | {(coordinate, MAP_WIDTH - 1) for coordinate in positions}
        )

        self.assertTrue(boundary_centers.issubset(coordinates))
        self.assertTrue(grid.issubset(coordinates))
        self.assertIn((65, 64), coordinates)
        self.assertIn((64, 65), coordinates)
        self.assertEqual(83, len(coordinates))

    def test_upper_left_corner_is_derived_from_measured_direction_translations(self):
        """Select the source corner that empirically projects to the image's top left."""
        measured_translations = (
            ((8, 4), (8, -4), (0, 127)),
            ((8, -4), (-8, -4), (127, 127)),
            ((-8, -4), (-8, 4), (127, 0)),
            ((-8, 4), (8, 4), (0, 0)),
        )

        for row_translation, column_translation, expected_corner in measured_translations:
            with self.subTest(expected_corner=expected_corner):
                self.assertEqual(
                    expected_corner,
                    native_view_upper_left_corner(row_translation, column_translation),
                )

    def test_measured_view_schedule_scans_a_dense_upper_left_corner(self):
        """Add every one-cell view center in the measured upper-left 17x17 patch."""
        row_translation, column_translation = (8, 4), (8, -4)
        coordinates = set(native_view_coordinates(
            row_translation=row_translation,
            column_translation=column_translation,
        ))

        self.assertTrue({
            (row, column)
            for row in range(17)
            for column in range(111, MAP_WIDTH)
        }.issubset(coordinates))
        self.assertEqual(368, len(coordinates))

    def test_view_schedule_includes_the_runtime_pointer_coordinate(self):
        """Include a live camera position omitted by the regular grid and corner scan."""
        coordinates = native_view_coordinates(
            row_translation=(8, 4),
            column_translation=(8, -4),
            focus_coordinate=(109, 57),
        )

        self.assertIn((109, 57), coordinates)
        self.assertEqual(369, len(coordinates))
        with self.assertRaisesRegex(ValueError, "within the 128-by-128 world"):
            native_view_coordinates(
                row_translation=(8, 4),
                column_translation=(8, -4),
                focus_coordinate=(MAP_WIDTH, 0),
            )

    def test_city_overview_renders_every_scheduled_location(self):
        """Pass the measured dense-corner schedule to the native renderer."""
        client = Mock()
        view = Image.new("RGB", NATIVE_VIEW_SIZE, (20, 24, 18))
        rendered = []

        def capture(client, row, column, direction):
            rendered.append((row, column))
            return view

        with (
            patch("ant_attack.capture_native_view", side_effect=capture),
            patch("ant_attack.infer_native_translation", side_effect=[(8, 4), (8, -4)]),
            patch("ant_attack.compose_native_views", return_value=view),
        ):
            create_city_overview(
                client, bytes(MAP_SIZE), direction=0, focus_coordinate=(109, 57)
            )

        expected_coordinates = native_view_coordinates(
            row_translation=(8, 4),
            column_translation=(8, -4),
            focus_coordinate=(109, 57),
        )
        self.assertEqual(set(expected_coordinates), set(rendered))
        self.assertEqual(369, len(rendered))

    def test_composes_views_so_each_native_capture_overlays_pixel_exactly(self):
        """Mosaic translated screens without changing any captured pixels."""
        reference = native_pixel_sample()
        moved_row = native_pixel_sample(8, 4)
        overview = compose_native_views(
            [(0, 0, reference), (1, 0, moved_row)],
            row_translation=(8, 4),
            column_translation=(8, -4),
        )

        self.assertEqual((2264, 1132), overview.size)
        self.assertEqual(reference.tobytes(), overview.crop((0, 508, 232, 624)).tobytes())
        self.assertEqual(moved_row.tobytes(), overview.crop((8, 512, 240, 628)).tobytes())

    def test_centers_visible_map_pixels_without_discarding_native_capture_pixels(self):
        """Center the map footprint while retaining all input mosaic pixels."""
        background = (194, 196, 188)
        image = Image.new("RGB", (200, 100), background)
        ImageDraw.Draw(image).rectangle((10, 20, 149, 79), fill=(24, 28, 20))

        centered = center_map_image(image)

        self.assertEqual((240, 100), centered.size)
        self.assertEqual(image.tobytes(), centered.crop((40, 0, 240, 100)).tobytes())
        map_bounds = ImageChops.difference(
            centered, Image.new("RGB", centered.size, background)
        ).convert("L").getbbox()
        self.assertEqual((50, 20, 190, 80), map_bounds)

    def test_rejects_native_views_with_conflicting_overlap_pixels(self):
        """Fail rather than silently blend captures that disagree at a seam."""
        reference = native_pixel_sample()
        moved_row = native_pixel_sample(8, 4)
        moved_row.putpixel((20, 20), (255, 0, 255))

        with self.assertRaisesRegex(RuntimeError, "overlap"):
            compose_native_views(
                [(0, 0, reference), (1, 0, moved_row)],
                row_translation=(8, 4),
                column_translation=(8, -4),
            )


if __name__ == "__main__":
    unittest.main()