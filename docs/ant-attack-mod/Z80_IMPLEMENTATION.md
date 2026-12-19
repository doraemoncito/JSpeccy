# Ant Attack Fullscreen 128K - Z80 Implementation Details

> **Unverified historical pseudocode.** The addresses and routines below are not validated for `Hormigas (Microbyte).tzx`; in particular `$82A0` is an object-field copy routine, not a clear routine. Do not assemble or patch this design. See `source/RENDERER_NOTES.md` for current source evidence.

This document provides the assembly logic for the optimized rendering engine.

## 1. Horizon Occlusion Check
**Location**: Part of the main draw loop.
**Buffer**: `HORIZON` at $5C00 (32 bytes).

```z80
; Input: 
; BC = Screen X (0-31)
; A  = Y_top (pixel row of the block roof)

CHECK_OCCLUSION:
    LD L, A             ; Store Y_top in L
    LD H, 0
    LD A, (BC)          ; Load current horizon height for column X
    CP L                ; Compare Horizon[X] with Y_top
    JR C, OCCLUDED      ; If Horizon[X] < Y_top, the block is hidden
    
    ; Check column X+1 since blocks span 2 columns
    INC BC
    LD A, (BC)
    CP L
    JR C, OCCLUDED
    
    ; Not occluded - proceed to draw
    RET
OCCLUDED:
    RET ; Signal to skip drawing this block
```

## 2. Pre-shifted Block Blitter
**Tables**: Even-aligned at $6140, Odd-aligned at $6180.
**Logic**: Instead of shifting bits at runtime, we select the table based on `X AND 1`.

```z80
; Input:
; HL = Destination Screen Address
; DE = Block Face Table Pointer (Even or Odd)
; B  = Number of scanlines to draw

DRAW_BLOCK_FACE:
    LD A, 0
DRAW_LOOP:
    LD A, (DE)          ; Load pre-shifted pixel data
    OR (HL)             ; Merge with existing screen data (OR for solid blocks)
    LD (HL), A
    INC DE
    INC HL
    DEC B
    JR NZ, DRAW_LOOP
    RET
```

## 3. Expanded Cull Window (32x38)
**Map**: $C000 (128x128)
**Buffer**: $5C40 (32x38)

```z80
; Logic:
; Outer loop: 38 rows (Y)
; Inner loop: 32 columns (X)
; Map index = (Y * 128) + X (adjusted for camera offset and orientation)

CULL_WINDOW:
    LD B, 38            ; Row counter
    LD HL, $5C40        ; Target buffer
CULL_Y_LOOP:
    PUSH BC
    LD B, 32            ; Column counter
CULL_X_LOOP:
    ; ... Calculate Map Address based on Camera X, Y and Orientation ...
    ; LD A, (MAP_ADDR)
    ; LD (HL), A        ; Store in Cull Buffer
    INC HL
    DEC B
    JR NZ, CULL_X_LOOP
    
    ; ... Advance Map Address to next row ...
    POP BC
    DEC B
    JR NZ, CULL_Y_LOOP
    RET
```

## 4. Frame Pacing (IM2)
**ISR**: $5B00

```z80
VBLANK_ISR:
    PUSH HL
    LD HL, FRAME_TICKS  ; Address of a 16-bit counter
    INC (HL)
    INC (HL+1)
    POP HL
    EI
    RETI
```
