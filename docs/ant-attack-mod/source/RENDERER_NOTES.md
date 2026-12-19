# Hormigas renderer observations

These observations are from `Hormigas (Microbyte).tzx`, its retained payload/disassembly, and JSpeccy runtime traces. Treat disassembly-only boundaries as provisional until exercised across gameplay states.

| Address | Evidence-based interpretation |
|---|---|
| `$84A0` | Main render path: calls `$83B0`, `$81B0`, `$8300` four times, then sprite/draw helpers and `$8100`. |
| `$83B0` | Direction dispatch; sets `IX=$B180` and `A=$15` (21 iterations). |
| `$B180-$B41F` | 21×32 view-cell storage. The next live variables begin at `$B420`; do not enlarge this buffer in place. |
| `$B420-$B4FF` | Live game variables and object records; object records start at `$B450`. |
| `$B500` onward | Plane-building storage: initialized by `$8160`, populated from `$B180`-based data by `$8180`, and searched by `$8500`. The initializer's 64 rows use a 9-byte stride and write through `$B73E`. |
| `$8300` | Rotating render-buffer clear. It writes 32-byte runs, 29 iterations, with a `$81` row stride; run starts rotate among `$A180`, `$A1A0`, `$A1C0`, reaching `$AFEF`. |
| `$8100` | Screen-copy routine. Starts from `HL=$A180`, skips one byte, then copies 30 bytes from each 32-byte source slot; two passes cover 116 slots through `$AFFF`. The destination starts at `$4421` (byte column 1, pixel row 12), mapping to 240×116 pixels at x=8–247, y=12–127. Do not replace with a flat linear screen copy. |
| `$82A0` | Copies four fields from `(IY+offset)` to `(IX+offset)`; it is not a buffer-clear routine. |

Runtime evidence: a 100-frame write trace over `$A000-$AFFF` recorded 16,384 writes, with repeated renderer writes beginning at `$A1A0`. A 100-frame trace over `$B180-$B77F` recorded writes from `$8390/$8397` in the view area and from `$8167-$8175`, `$818A-$819F` in plane-building storage. The trace is evidence of live use, not a complete access map.

One active-play sample after the second `SPACE` had `PC=$851B`, `SP=$7FDF`, `I=$98`, `IM=2`; another sample read `$5B5C=$10`. These do not establish the lowest stack pointer, full interrupt-vector behavior, or 128K paging transitions. Keep memory layout and frame pacing unresolved until those are measured.

A 100-frame screen-memory write trace recorded 16,300 writes grouped at PC `$8117`, with first destination `$4421`, source `HL=$A181`, `DE=$4421`, and `BC=$001E`; this confirms the active 30-byte copy path reaches screen RAM. The current loaded source and retained listing both encode `$8100: LD HL,$A180; LD DE,$4421` (`21 80 A1 11 21 44`). A prior emulator dump beginning `21 80 A1 11 44 06` does not match this source and should be treated as stale or cross-image data; it is not evidence that the `$4421` operand is self-modified.

Additional active-play traces in the 128K emulator recorded no reads in `$C000-$DFFF` during one 100-frame window and no writes there during a separate 100-frame window. The bytes at `$C000` are nevertheless non-empty loaded source data (`3F 0F 0F 07 ...`), so the quiet sample does not make that region free. In separate 100-frame windows, `$E000-$FFFF` had 4,364 reads (mostly from `$F6B9`, attributed to renderer PC `$838E`) and 72 writes at `$FCBA` (trace PC `$8958`; the preceding listing instruction is `LD (DE),A` at `$8957`). These upper addresses are live and must remain reserved pending broader scene coverage.

Two apparent extension gaps are also active: a 100-frame read trace recorded 704 reads in `$B000-$B17F` from PCs `$8256-$8297`, and another recorded 4,992 reads in `$B780-$BFFF` from PCs `$80BE/$80C0/$80C5/$80C7`, with first addresses around `$BEC0`. Neither range is approved for the added 76 rows required by a 192-row buffer.

A `$7000-$7FFF` write trace captured the full 16,384-event capacity; its displayed first writes fall at `$7FD6-$7FDE`, but the capped summary is not a stack high-water measurement. Shorter uncapped samples captured 5,664 writes over 20 frames, with the lowest observed address `$7FD0`, and 12,126 writes over 40 frames, with the lowest observed address `$7FD6`. These are memory-write addresses rather than direct `SP` samples; differing minima show that they do not establish a global stack boundary. The source listing sets `I=$98`, selects IM2, then executes `DI`; its identified executable `OUT` instructions target `$FE`, with no `$7FFD` write found in the linear listing. Because the listing includes mixed code/data and self-modifying regions, confirm bank behavior dynamically before depending on this scan. The memory-layout gate remains open.