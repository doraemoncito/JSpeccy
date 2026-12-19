"""Tests for extracting and preserving the Microbyte Hormigas TZX payload."""

import unittest
from pathlib import Path

from hormigas_tzx import (
    EXPECTED_LOAD_ORIGIN,
    EXPECTED_PAYLOAD_SIZE,
    LOAD_SIGNATURE,
    extract_game_payload,
    parse_tzx_blocks,
    replace_game_payload,
    xor_bytes,
)


ROOT = Path(__file__).resolve().parents[2]


def checked_block(data):
    block = bytearray(data)
    block[-1] = xor_bytes(block[:-1])
    return bytes(block)


def standard_speed_block(data):
    return b"\x10\x00\x00" + len(data).to_bytes(2, "little") + data


def sample_tzx():
    header = bytearray(19)
    header[1] = 0x00
    header[2:12] = b"ANT ATTACK"
    header = checked_block(header)

    loader = bytearray(78)
    loader[0] = 0xFF
    loader[56:56 + len(LOAD_SIGNATURE)] = LOAD_SIGNATURE
    loader = checked_block(loader)

    payload = bytes(index % 256 for index in range(EXPECTED_PAYLOAD_SIZE))
    code_block = checked_block(b"\xFF" + payload + b"\x00")
    archive_info = b"\x32\x03\x00\x01\x00\x00"
    return (
        b"ZXTape!\x1a\x01\x10"
        + archive_info
        + standard_speed_block(header)
        + standard_speed_block(loader)
        + standard_speed_block(code_block)
    )


class HormigasTzxTest(unittest.TestCase):
    """Validate source extraction, checksums, and non-target TZX preservation."""

    def test_extracts_the_checked_in_source_tape(self):
        source = (ROOT / "Hormigas (Microbyte).tzx").read_bytes()

        origin, payload = extract_game_payload(source)

        self.assertEqual(EXPECTED_LOAD_ORIGIN, origin)
        self.assertEqual(EXPECTED_PAYLOAD_SIZE, len(payload))
        self.assertEqual(bytes.fromhex("FF 00 1C 20 0D 05"), payload[:6])

    def test_replaces_only_the_code_payload_and_recomputes_checksum(self):
        source = sample_tzx()
        origin, original_payload = extract_game_payload(source)
        replacement = bytes(reversed(original_payload))

        updated = replace_game_payload(source, replacement)

        self.assertEqual((origin, replacement), extract_game_payload(updated))
        source_blocks = parse_tzx_blocks(source)
        updated_blocks = parse_tzx_blocks(updated)
        self.assertEqual(source_blocks, updated_blocks)
        code_block = [block for block in updated_blocks if block.block_id == 0x10][-1]
        data = updated[code_block.data_offset:code_block.data_offset + code_block.data_length]
        self.assertEqual(0, xor_bytes(data))
        self.assertEqual(source[:code_block.data_offset], updated[:code_block.data_offset])

    def test_rejects_a_corrupt_standard_block_checksum(self):
        source = bytearray(sample_tzx())
        code_block = [block for block in parse_tzx_blocks(source) if block.block_id == 0x10][-1]
        source[code_block.data_offset + 1] ^= 0x01

        with self.assertRaisesRegex(ValueError, "invalid XOR checksum"):
            extract_game_payload(bytes(source))

    def test_rejects_a_replacement_with_a_different_size(self):
        with self.assertRaisesRegex(ValueError, "must remain"):
            replace_game_payload(sample_tzx(), bytes(EXPECTED_PAYLOAD_SIZE - 1))

    def test_rejects_unsupported_or_truncated_tzx_blocks(self):
        with self.assertRaisesRegex(ValueError, "Unsupported TZX block"):
            parse_tzx_blocks(b"ZXTape!\x1a\x01\x10\x35")
        with self.assertRaisesRegex(ValueError, "Truncated standard-speed block"):
            parse_tzx_blocks(b"ZXTape!\x1a\x01\x10\x10\x00")


if __name__ == "__main__":
    unittest.main()