#!/usr/bin/env python3
"""Extract or replace the machine-code data block in the Microbyte TZX."""

import argparse
import sys
from dataclasses import dataclass
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
TZX_HEADER = b"ZXTape!\x1a"
DEFAULT_SOURCE = ROOT / "Hormigas (Microbyte).tzx"
DEFAULT_OUTPUT = ROOT / "docs/ant-attack-mod/source/hormigas-original.bin"
LOAD_SIGNATURE = bytes.fromhex("DD 21 00 5C 11 00 A4")
EXPECTED_LOAD_ORIGIN = 0x5C00
EXPECTED_PAYLOAD_SIZE = 0xA400


@dataclass(frozen=True)
class TzxBlock:
    block_id: int
    data_offset: int
    data_length: int


def xor_bytes(data):
    """Return the XOR of all bytes in a block."""
    value = 0
    for byte in data:
        value ^= byte
    return value


def parse_tzx_blocks(tzx_data):
    """Parse the TZX block types used by the original Microbyte tape."""
    if len(tzx_data) < 10 or tzx_data[:8] != TZX_HEADER:
        raise ValueError("Input is not a TZX file")

    blocks = []
    offset = 10
    while offset < len(tzx_data):
        block_start = offset
        block_id = tzx_data[offset]
        offset += 1

        if block_id == 0x10:
            if offset + 4 > len(tzx_data):
                raise ValueError(f"Truncated standard-speed block at 0x{block_start:X}")
            data_length = int.from_bytes(tzx_data[offset + 2:offset + 4], "little")
            data_offset = offset + 4
        elif block_id == 0x30:
            if offset >= len(tzx_data):
                raise ValueError(f"Truncated text block at 0x{block_start:X}")
            data_length = tzx_data[offset]
            data_offset = offset + 1
        elif block_id == 0x32:
            if offset + 2 > len(tzx_data):
                raise ValueError(f"Truncated archive-info block at 0x{block_start:X}")
            data_length = int.from_bytes(tzx_data[offset:offset + 2], "little")
            data_offset = offset + 2
        else:
            raise ValueError(f"Unsupported TZX block 0x{block_id:02X} at 0x{block_start:X}")

        block_end = data_offset + data_length
        if block_end > len(tzx_data):
            raise ValueError(f"Truncated TZX block 0x{block_id:02X} at 0x{block_start:X}")
        blocks.append(TzxBlock(block_id, data_offset, data_length))
        offset = block_end

    return blocks


def extract_game_payload(tzx_data):
    """Validate this tape's loader and return its code load address and payload."""
    blocks = parse_tzx_blocks(tzx_data)
    data_blocks = [block for block in blocks if block.block_id == 0x10]
    if len(data_blocks) != 3:
        raise ValueError(f"Expected 3 standard-speed data blocks, found {len(data_blocks)}")

    header_block, loader_block, code_block = data_blocks
    header = tzx_data[header_block.data_offset:header_block.data_offset + header_block.data_length]
    loader = tzx_data[loader_block.data_offset:loader_block.data_offset + loader_block.data_length]
    tape_code = tzx_data[code_block.data_offset:code_block.data_offset + code_block.data_length]

    for index, block_data in enumerate((header, loader, tape_code), start=1):
        if xor_bytes(block_data) != 0:
            raise ValueError(f"Standard-speed block {index} has an invalid XOR checksum")

    if len(header) < 12 or header[0] != 0x00 or b"ANT ATTACK" not in header:
        raise ValueError("First data block is not the expected ANT ATTACK header")
    if not loader or loader[0] != 0xFF:
        raise ValueError("Second data block is not the expected BASIC loader data")

    load_signature_offset = loader.find(LOAD_SIGNATURE)
    if load_signature_offset < 0:
        raise ValueError("BASIC loader does not contain the verified load address/length")
    load_origin = int.from_bytes(loader[load_signature_offset + 2:load_signature_offset + 4], "little")
    declared_size = int.from_bytes(loader[load_signature_offset + 5:load_signature_offset + 7], "little")

    if load_origin != EXPECTED_LOAD_ORIGIN:
        raise ValueError(f"Unexpected source load address: 0x{load_origin:04X}")
    if declared_size != EXPECTED_PAYLOAD_SIZE:
        raise ValueError(f"Unexpected source payload size: 0x{declared_size:X}")
    if len(tape_code) < 2 or tape_code[0] != 0xFF:
        raise ValueError("Final data block does not have a CODE flag byte")

    payload = tape_code[1:-1]
    if len(payload) != declared_size:
        raise ValueError(
            f"Loader expects {declared_size} code bytes, final block contains {len(payload)}"
        )
    if load_origin + len(payload) != 0x10000:
        raise ValueError("Source payload does not end at the top of the 64K address space")

    return load_origin, payload


def replace_game_payload(tzx_data, payload):
    """Replace only the final code payload and recompute its tape checksum."""
    load_origin, original_payload = extract_game_payload(tzx_data)
    payload = bytes(payload)
    if len(payload) != len(original_payload):
        raise ValueError(f"Replacement payload must remain {len(original_payload)} bytes")

    code_block = [block for block in parse_tzx_blocks(tzx_data) if block.block_id == 0x10][-1]
    output = bytearray(tzx_data)
    payload_start = code_block.data_offset + 1
    output[payload_start:payload_start + len(payload)] = payload
    checksum_offset = code_block.data_offset + code_block.data_length - 1
    output[checksum_offset] = xor_bytes(output[code_block.data_offset:checksum_offset])

    new_origin, new_payload = extract_game_payload(bytes(output))
    if new_origin != load_origin or new_payload != payload:
        raise ValueError("TZX payload replacement failed validation")
    return bytes(output)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", type=Path, default=DEFAULT_SOURCE)
    parser.add_argument("--output", type=Path, default=DEFAULT_OUTPUT)
    parser.add_argument("--force", action="store_true", help="Overwrite an existing output file")
    args = parser.parse_args(argv)

    if not args.input.is_file():
        parser.error(f"Input file not found: {args.input}")
    if args.input.resolve() == args.output.resolve():
        parser.error("Output must not overwrite the original TZX")
    if args.output.exists() and not args.force:
        parser.error(f"Output already exists (use --force to replace it): {args.output}")

    try:
        load_origin, payload = extract_game_payload(args.input.read_bytes())
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_bytes(payload)
    except (OSError, ValueError) as error:
        print(f"Error: {error}", file=sys.stderr)
        return 1

    print(f"Extracted {len(payload)} bytes at 0x{load_origin:04X} to {args.output}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())