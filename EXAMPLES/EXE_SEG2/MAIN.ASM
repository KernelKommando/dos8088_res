.8086
.model large

; ###################
; Segment Definitions
; ###################

CODE_SEGMENT segment para
CODE_SEGMENT ends

DATA_SEGMENT segment para
DATA_SEGMENT ends

STACK_SEGMENT segment para stack
STACK_SEGMENT ends

TEMP_SEGMENT segment para
TEMP_SEGMENT ends

; ###################
;    Main Program
; ###################

STACK_SEGMENT segment para stack
    db 100h dup (0)
STACK_SEGMENT ends

DATA_SEGMENT segment para
    PSP dw 0
    programName db "MS-DOS EXE with Additional Segment Definitions.",'$'
DATA_SEGMENT ends

TEMP_SEGMENT segment para
    assume cs:TEMP_SEGMENT, ds:DATA_SEGMENT
entrypoint proc far
    mov ax, ds
    mov bx, DATA_SEGMENT
    mov ds, bx
    mov PSP, ax
    jmp main
entrypoint endp
TEMP_SEGMENT ends

CODE_SEGMENT segment para
    assume cs:CODE_SEGMENT, ds:DATA_SEGMENT
main proc far
    mov dx, OFFSET programName
    mov ah, 009h
    int 21h
    jmp exitSuccess
main endp

exitSuccess proc far
    mov ax, 04C00h
    int 21h
exitSuccess endp

CODE_SEGMENT ends


end entrypoint
