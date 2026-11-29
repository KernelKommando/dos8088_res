.8086
.model huge

; ###################
; Segment Definitions
; ###################

CODE_SEGMENT segment para public
    db "CODE"
CODE_SEGMENT ends

DATA_SEGMENT segment para public
    db "DATA"
DATA_SEGMENT ends

StackSize EQU 100h
STACK_SEGMENT segment para stack
    db "STACK"
    db StackSize-5 dup (0)
STACK_SEGMENT ends

TEMP_SEGMENT segment para public
    db "TEMP"
TEMP_SEGMENT ends

; ###################
;    Main Program
; ###################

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

    mov dx, OFFSET helloWorld
    call displayTextFar

    hello:

    mov ax, 04C00h
    int 21h
main endp

displayText proc near
    mov ah, 009h
    int 21h
    ret
displayText endp

CODE_SEGMENT ends

TEMP_SEGMENT segment para public
displayTextFar proc far
    mov ah, 009h
    int 21h
    ret
displayTextFar endp
TEMP_SEGMENT ends

end main





