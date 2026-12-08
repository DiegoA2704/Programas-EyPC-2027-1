extern print_str
global _start

section .data
    nombre db "Adrian", 0
    msg_error_1 db "Error fatal: faltan argumentos", 10, 0
    msg_error_2 db "Error: No se pudo abrir el archivo", 0

section .text
_start:
    push ebp
    mov ebp, esp
    sub esp, 10
    push esi

    mov eax, [ebp + 4]
    cmp eax, 2
    jl .error_args

    mov eax, 5
    mov ebx, [ebp + 12]
    mov ecx, 1              ; O_WRONLY
    int 0x80

    test eax, eax
    js .error_apertura
    mov [ebp - 4], eax

    mov esi, 0
.ciclo_escritura:
    cmp esi, 6
    jge .fin_escritura

    mov eax, 4
    mov ebx, [ebp - 4]
    lea ecx, [nombre + esi]
    mov edx, 1
    int 0x80

    inc esi
    jmp .ciclo_escritura

.fin_escritura:
    mov eax, 6
    mov ebx, [ebp - 4]
    int 0x80
    jmp .salir

.error_apertura:
    push msg_error_2
    call print_str
    add esp, 4
    jmp .salir

.error_args:
    push msg_error_1
    call print_str
    add esp, 4

.salir:
    pop esi
    add esp, 10
    mov esp, ebp
    pop ebp
    mov eax, 1
    xor ebx, ebx
    int 0x80
