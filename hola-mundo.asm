; Hola mundo en NASM IA-32 Linux
section .data
    msg db "Hola mundo", 10
    len equ $ - msg

section .text
    global _start

_start:
    mov eax, 4          ; syscall write
    mov ebx, 1          ; stdout
    mov ecx, msg        ; dirección del mensaje
    mov edx, len        ; longitud
    int 0x80

    mov eax, 1          ; syscall exit
    mov ebx, 0
    int 0x80
