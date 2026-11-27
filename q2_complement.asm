; Name: Sabra Mohamed
; Student ID: 2025002479
; Section: Lab Group 4
; Question: Q2 1's and 2's Complement

LDA 2500H   ; Load 8-bit number from 2500H into Accumulator
CMA         ; 1's complement of Accumulator
STA 2501H   ; Store 1's complement at 2501H
INR A       ; Add 1 to get 2's complement
STA 2502H   ; Store 2's complement at 2502H
HLT         ; Halt execution