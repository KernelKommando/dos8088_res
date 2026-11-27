.8086
.model tiny
.code
org 100h

    mov dx, OFFSET helloWorld
    mov ah, 009h
    int 21h

    mov ax, 04C00h
    int 21h

    ; Data
    helloWorld db "Nobody needs more than 640k of RAM.",'$'

end
