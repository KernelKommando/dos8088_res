.8086
.model small

STACK_SEGMENT segment para stack
    db 100h dup (0)
STACK_SEGMENT ends

DATA_SEGMENT segment para
    PSP dw 0
    helloWorld db "MS-DOS EXE Executable With Custom Segment Definitions",'$'
DATA_SEGMENT ends

CODE_SEGMENT segment para

    assume cs:CODE_SEGMENT, ds:DATA_SEGMENT
main proc
    mov bx, ds
    mov ax, DATA_SEGMENT
    mov ds, ax
    mov PSP, bx

    mov dx, OFFSET helloWorld
    mov ah, 009h
    int 21h

    mov ax, 04C00h
    int 21h
main endp

CODE_SEGMENT ends

end main
