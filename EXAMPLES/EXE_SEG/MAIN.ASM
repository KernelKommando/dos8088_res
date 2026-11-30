.8086
.model large

StackSize EQU 100h
STACK_SEGMENT segment para stack
    db StackSize dup (0)
STACK_SEGMENT ends

DATA_SEGMENT segment para public
    PSP dw 0
    helloWorld db "Nobody needs more than 640k of RAM.",'$'
DATA_SEGMENT ends

CODE_SEGMENT segment para public
assume ds:DATA_SEGMENT

main proc
    mov ax, ds
    mov bx, DATA_SEGMENT
    mov ds, bx
    mov PSP, ax

    mov dx, OFFSET helloWorld
    call displayText

    mov ax, 04C00h
    int 21h
main endp

displayText proc near
    mov ah, 009h
    int 21h
    ret
displayText endp

CODE_SEGMENT ends

end main
