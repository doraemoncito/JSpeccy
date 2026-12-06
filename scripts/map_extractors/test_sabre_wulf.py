"""Unit tests for snapshot-derived Sabre Wulf map data parsing."""

import argparse
import unittest

from sabre_wulf import decode_room_layout, parse_room_descriptor, parse_room_id


class SabreWulfMapParsingTest(unittest.TestCase):
    """Check validation of room grids, pointer tables, and descriptor lists."""

    def test_decodes_row_major_room_ids_and_little_endian_pointers(self):
        """Preserve the 256 grid bytes and decode each descriptor pointer."""
        grid = bytes([0, 47] + [0] * 254)
        pointers = b"".join((0x6200 + index * 2).to_bytes(2, "little") for index in range(48))

        decoded_grid, decoded_pointers = decode_room_layout(grid, pointers)

        self.assertEqual(grid, decoded_grid)
        self.assertEqual(0x6200, decoded_pointers[0])
        self.assertEqual(0x625E, decoded_pointers[47])

    def test_rejects_room_ids_outside_the_pointer_table(self):
        """Reject a grid that references a room ID without a descriptor pointer."""
        grid = bytes([48] + [0] * 255)
        pointers = b"".join((0x6200 + index * 2).to_bytes(2, "little") for index in range(48))

        with self.assertRaisesRegex(ValueError, "outside the pointer table"):
            decode_room_layout(grid, pointers)

    def test_rejects_pointers_outside_ram(self):
        """Reject a descriptor pointer that targets ROM rather than snapshot RAM."""
        grid = bytes(256)
        pointers = b"\xff\x3f" + b"\x00\x62" * 47

        with self.assertRaisesRegex(ValueError, "invalid addresses"):
            decode_room_layout(grid, pointers)

    def test_parses_command_pairs_until_the_zero_terminator(self):
        """Return the descriptor's command/value words without including its terminator."""
        data = bytes.fromhex("0c 7c 00 10 34 12 78 56 00 00 00 00")

        self.assertEqual(
            [(0x7C0C, 0x1000), (0x1234, 0x5678)],
            parse_room_descriptor(data, 0x6200),
        )

    def test_rejects_unterminated_descriptor(self):
        """Reject a command list that does not contain a bounded zero terminator."""
        with self.assertRaisesRegex(ValueError, "no bounded zero terminator"):
            parse_room_descriptor(bytes.fromhex("01 00 02 00"), 0x6200)

    def test_parses_only_valid_room_ids(self):
        """Accept decimal and prefixed hexadecimal IDs within the pointer-table range."""
        self.assertEqual(15, parse_room_id("15"))
        self.assertEqual(47, parse_room_id("0x2f"))
        with self.assertRaises(argparse.ArgumentTypeError):
            parse_room_id("0x30")


if __name__ == "__main__":
    unittest.main()