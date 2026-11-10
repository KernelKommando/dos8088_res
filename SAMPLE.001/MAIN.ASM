.8086
.model tiny
.code
org 100h

    push cs
    pop ds

    mov dx, OFFSET helloWorld
    mov ah, 009h
    int 21h

    mov ax, 0003Fh
    int 21h

    ; Data
    helloWorld db "Nobody needs more than 640k of RAM.",'$'

end
