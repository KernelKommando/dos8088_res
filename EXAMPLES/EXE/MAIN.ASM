.8086
.model small
.stack 100h
.data
    PSP dw 0
    helloWorld db "Nobody needs more than 640k of RAM.",'$'

.code

main proc

    mov ax, ds
    mov bx, @DATA
    mov ds, bx
    mov PSP, ax

    mov dx, OFFSET helloWorld
    mov ah, 009h
    int 21h

    mov ax, 04C00h
    int 21h

main endp

end main
; END statement defines entry point
