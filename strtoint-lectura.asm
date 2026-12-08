; Lectura inicial de cadena para strtoint
section .data
    num dd 0
    msg db "Ingresa un número", 10
    signo db 1
    len equ $ - msg

section .bss
    numstr resb 12

section .text
    global _start

strtoint:
    mov eax, 4
    mov ebx, 1
    mov ecx, msg
    mov edx, len
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, numstr
    mov edx, 12
    int 0x80

    cmp byte [numstr], '-'
    jne sin_signo
    neg byte [signo]
    inc byte [i]
sin_signo:
    mov dword [num], 0
    mov ebx, numstr
    mov esi, [i]
    cmp byte [ebx + esi], 10
    je fin
    mov al, [ebx + esi]
    sub al, '0'
