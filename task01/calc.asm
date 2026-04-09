org 0x100

section .data
    a db 5
    b db 3
    c db 2
    resultMsg db 'Result: $'

section .text
_start:
    mov al, [b]     ; AL = b
    sub al, [c]     ; AL = b - c
    add al, [a]     ; AL = b - c + a

    add al, 30h     ; Перетворення в ASCII

    ; Вивід рядка
    mov ah, 09h
    lea dx, resultMsg
    int 21h

    ; Вивід числа
    mov dl, al
    mov ah, 02h
    int 21h

    ; Завершення програми
    mov ax, 4c00h
    int 21h