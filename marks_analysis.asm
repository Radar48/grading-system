include 'emu8086.inc'    ;include library for input/output macros

JMP START      ;jump to main program start

DATA SEGMENT
    N       DW ?
    MARKS   DB 100 DUP (?)   ;array to store upto 100 marks

    MSG1    DB 'How many students? (max 100): ', 0
    MSG2    DB 0Dh,0Ah,'Enter mark: ', 0
    MSG3    DB 0Dh,0Ah,'--- Sorted Marks (High to Low) ---',0Dh,0Ah,0
    MSG4    DB 0Dh,0Ah,'Highest: ', 0
    MSG5    DB 0Dh,0Ah,'Lowest: ', 0
    MSG6    DB 0Dh,0Ah,'Average: ', 0
    MSG7    DB 0Dh,0Ah,'Passed: ', 0
    MSG8    DB 0Dh,0Ah,'Failed: ', 0
    GRADE_MSG DB ' Grade: $'      ; massage before grading

    PASSMARK DB 40      ;passmark threshold
DATA ENDS

CODE SEGMENT
    ASSUME DS:DATA, CS:CODE

START:
    MOV AX, DATA          ;load data segment address
    MOV DS, AX            ;initialize DS register

    DEFINE_SCAN_NUM        ;macro for reading number
    DEFINE_PRINT_STRING     ;macro for printing string
    DEFINE_PRINT_NUM_UNS     ;macro for printing number

    ; -------------------------
    ; INPUT NUMBER OF STUDENTS
    ; -------------------------
    LEA SI, MSG1
    CALL PRINT_STRING
    CALL SCAN_NUM
    MOV N, CX

    ; -------------------------
    ; INPUT MARKS
    ; -------------------------
    MOV DI, 0
READ_LOOP:
    LEA SI, MSG2
    CALL PRINT_STRING
    CALL SCAN_NUM
    MOV MARKS[DI], CL
    INC DI
    CMP DI, N
    JL READ_LOOP

    ; -------------------------
    ; BUBBLE SORT (DESCENDING)
    ; -------------------------
    MOV CX, N
    DEC CX

OUTER_LOOP:
    PUSH CX
    MOV DI, 0
    MOV CX, N
    DEC CX

INNER_LOOP:
    MOV AL, MARKS[DI]
    MOV BL, MARKS[DI+1]
    CMP BL, AL
    JBE NO_SWAP

    ; swap
    MOV MARKS[DI], BL
    MOV MARKS[DI+1], AL

NO_SWAP:
    INC DI
    LOOP INNER_LOOP

    POP CX
    LOOP OUTER_LOOP

    ; -------------------------
    ; PRINT SORTED MARKS + GRADES
    ; -------------------------
    LEA SI, MSG3
    CALL PRINT_STRING

    MOV DI, 0
    MOV BX, 1   ; rank

PRINT_LOOP:
    MOV AX, BX
    CALL PRINT_NUM_UNS
    PRINT ':'

    ; print mark
    MOV AL, MARKS[DI]
    MOV AH, 0
    CALL PRINT_NUM_UNS

    ; ---- PRINT GRADE ----
    LEA SI, GRADE_MSG
    CALL PRINT_STRING

    MOV AL, MARKS[DI]

    CMP AL, 70
    JAE GRADE_A
    CMP AL, 60
    JAE GRADE_B
    CMP AL, 50
    JAE GRADE_C
    CMP AL, 40
    JAE GRADE_D
    JMP GRADE_F

GRADE_A:
    MOV DL, 'A'
    JMP PRINT_G

GRADE_B:
    MOV DL, 'B'
    JMP PRINT_G

GRADE_C:
    MOV DL, 'C'
    JMP PRINT_G

GRADE_D:
    MOV DL, 'D'
    JMP PRINT_G

GRADE_F:
    MOV DL, 'F'

PRINT_G:
    MOV AH, 02h
    INT 21h

    PRINT 0Dh
    PRINT 0Ah

    INC DI
    INC BX
    CMP DI, N
    JL PRINT_LOOP

    ; -------------------------
    ; HIGHEST
    ; -------------------------
    LEA SI, MSG4
    CALL PRINT_STRING
    MOV AL, MARKS[0]
    MOV AH, 0
    CALL PRINT_NUM_UNS

    ; -------------------------
    ; LOWEST
    ; -------------------------
    LEA SI, MSG5
    CALL PRINT_STRING
    MOV DI, N
    DEC DI
    MOV AL, MARKS[DI]
    MOV AH, 0
    CALL PRINT_NUM_UNS

    ; -------------------------
    ; AVERAGE
    ; -------------------------
    LEA SI, MSG6
    CALL PRINT_STRING

    XOR AX, AX
    MOV CX, N
    MOV DI, 0

SUM_LOOP:
    MOV BL, MARKS[DI]
    XOR BH, BH
    ADD AX, BX
    INC DI
    LOOP SUM_LOOP

    MOV BX, N
    XOR DX, DX
    DIV BX
    CALL PRINT_NUM_UNS

    ; -------------------------
    ; PASS / FAIL COUNT
    ; -------------------------
    XOR BX, BX
    XOR DX, DX

    MOV DI, 0
    MOV CX, N

CHECK_LOOP:
    MOV AL, MARKS[DI]
    CMP AL, PASSMARK
    JB FAIL

    INC BX
    JMP NEXT

FAIL:
    INC DX

NEXT:
    INC DI
    LOOP CHECK_LOOP

    ; print pass
    LEA SI, MSG7
    CALL PRINT_STRING
    MOV AX, BX
    CALL PRINT_NUM_UNS

    ; print fail
    LEA SI, MSG8
    CALL PRINT_STRING
    MOV AX, DX
    CALL PRINT_NUM_UNS

    ; -------------------------
    ; END PROGRAM
    ; -------------------------
    MOV AH,4Ch
    INT 21h

CODE ENDS
END START
