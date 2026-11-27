; Name: Sabra Mohamed
; Student ID: 2025002479
; Section: Lab Group 4
; Question: Q1 8-Bit Addition with Carry

LDA 2500H       ; Load first 8-bit number into Accumulator
MOV B, A        ; Save first number in register B
LDA 2501H       ; Load second 8-bit number into Accumulator
ADD B           ; Add B to A; Carry flag (CY) set if overflow occurs
STA 2502H       ; Store 8-bit sum at 2502H

MVI C, 00H      ; Assume no carry (00H)
JNC STORE_CY    ; Jump if Carry flag is not set
MVI C, 01H      ; Set carry value to 01H if carry occurred

STORE_CY: MOV A, C
STA 2503H       ; Store carry at 2503H
HLT             ; Halt execution