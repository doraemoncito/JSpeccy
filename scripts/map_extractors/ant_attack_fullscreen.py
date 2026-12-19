#!/usr/bin/env python3
"""Validate the Hormigas source and refuse unverified fullscreen patches."""

import argparse
import sys
from pathlib import Path

from hormigas_tzx import extract_game_payload


ROOT = Path(__file__).resolve().parents[2]
DEFAULT_SOURCE = ROOT / "Hormigas (Microbyte).tzx"


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", type=Path, default=DEFAULT_SOURCE)
    args = parser.parse_args(argv)

    try:
        load_origin, payload = extract_game_payload(args.input.read_bytes())
    except (OSError, ValueError) as error:
        print(f"Error: {error}", file=sys.stderr)
        return 1

    print(f"Validated {len(payload)} source bytes at 0x{load_origin:04X} from {args.input}")
    print("No fullscreen patch set is validated; no output tape was written.", file=sys.stderr)
    return 2


if __name__ == "__main__":
    raise SystemExit(main())
