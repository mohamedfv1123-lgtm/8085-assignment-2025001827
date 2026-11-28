; Name: [Mohamed Ali Shaban]
; Student ID: [2025001827]
; Section: [3]
; Question: Q1 - 8-Bit Addition with Carry

        LDA 2500H       ; Load first number
        MOV B, A
        LDA 2501H       ; Load second number
        ADD B           ; A = second + first
        STA 2502H       ; Store 8-bit sum

        MVI A, 00H      ; Assume no carry
        JNC Q1_NO_CARRY
        INR A           ; Carry occurred: A = 01H
Q1_NO_CARRY:
        STA 2503H       ; Store carry flag as 00H or 01H
        HLT
