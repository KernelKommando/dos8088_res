.8086
.model tiny
.code

org 07C00h

main proc

    push cs
    pop ds
    mov si, OFFSET notify
    call printDSSI

    halt:
        hlt
    jmp halt

    ; Strings
    notify db "Invalid system disk, disconnect media and reboot your machine.",0

main endp

printDSSI proc
    cld
    xor bx, bx
    mov ah, 00Eh
    _loopPrintDSSI:
        lodsb
        cmp al, 0
        jz _endPrintDSSI
        int 010h
    jmp _loopPrintDSSI
    _endPrintDSSI:
    ret
printDSSI endp


_endOfCode:

; I dont know how to pad the file properly, so for now well try to increase or
; reduce the padding number until the BIN file is 512 bytes
Padding EQU 101
db (510-(Padding-12)) dup (0)
dw 0AA55h

end main

