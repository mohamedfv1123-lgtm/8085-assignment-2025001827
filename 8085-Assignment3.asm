; Name: [Mohamed Ali Shaban]
; Student ID: [2025001827]
; Section: [3]
; Question: Q3 - Count Even and Odd Numbers

        MVI B, 00H      ; B = even count
        MVI C, 00H      ; C = odd count

        LDA 2500H       ; Load array length N
        MOV D, A        ; D = remaining elements
        LXI H, 2501H    ; HL points to first array element

Q3_LOOP:
        MOV A, M         ; Read current element
        ANI 01H          ; Check least significant bit
        JNZ Q3_ODD       ; 1 means odd

        INR B            ; Increment even count
        JMP Q3_NEXT

Q3_ODD:
        INR C            ; Increment odd count

Q3_NEXT:
        INX H            ; Point to next element
        DCR D            ; Decrease remaining count
        JNZ Q3_LOOP     ; Continue until all elements are checked

        MOV A, B
        STA 2600H        ; Store even count
        MOV A, C
        STA 2601H        ; Store odd count
        HLT
