#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
    printf 'Usage: spectrum-screenshot OUTPUT.png FUSE_ARGUMENTS...\n' >&2
    printf 'Example: spectrum-screenshot screen.png --snapshot game.sna\n' >&2
    exit 2
fi

output=$(realpath -m "$1")
shift
mkdir -p "$(dirname "$output")"

xvfb-run -a -s '-screen 0 1024x768x24' bash -c '
    output=$1
    shift

    fuse-sdl --no-sound "$@" &
    emulator_pid=$!
    cleanup() {
        kill "$emulator_pid" 2>/dev/null || true
        wait "$emulator_pid" 2>/dev/null || true
    }
    trap cleanup EXIT

    sleep "${SCREENSHOT_DELAY:-5}"
    if ! kill -0 "$emulator_pid" 2>/dev/null; then
        wait "$emulator_pid"
        printf "Fuse exited before the screenshot could be captured.\\n" >&2
        exit 1
    fi

    import -window root "$output"
' spectrum-screenshot "$output" "$@"