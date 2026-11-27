; Name: Sabra Mohamed
; Student ID: 2025002479
; Section: Lab Group 4
; Question: Q3 Count Even and Odd Numbers in Array

LXI H, 2500H    ; HL points to array length N at 2500H
MOV D, M        ; D = N (array length)
MVI B, 00H      ; B = Even count
MVI C, 00H      ; C = Odd count

MOV A, D        ; Check if N == 0
CPI 00H
JZ STORE_RES    ; If length is 0, skip loop and store 0s

NEXT_ELEM: INX H
MOV A, M        ; Load current element into Accumulator
ANI 01H         ; Isolate LSB (0 = Even, 1 = Odd)
JZ IS_EVEN      ; Jump if Even

INR C           ; Increment Odd count
JMP DEC_COUNT

IS_EVEN: INR B

DEC_COUNT: DCR D
JNZ NEXT_ELEM   ; Repeat if more elements remain

STORE_RES: MOV A, B
STA 2600H
MOV A, C        ; Store Odd count at 2601H
STA 2601H
HLT             ; Halt execution