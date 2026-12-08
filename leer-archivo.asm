extern print_str
global _start

section .data
    msg_error_1 db "Error fatal: faltan argumentos", 10, 0
    msg_error_2 db "Error: No se pudo abrir el archivo ", 0

section .text
_start:
    push ebp
    mov ebp, esp
    sub esp, 6

    cmp dword [ebp + 4], 2
    jl .error_1

    ; abrir el archivo
    mov eax, 5
    mov ebx, [ebp + 12]
    mov ecx, 0              ; modo lectura
    int 0x80

    test eax, eax
    js .error_apertura
    mov [ebp - 4], eax

.ciclo_lectura:
    mov eax, 3
    mov ebx, [ebp - 4]      ; Descriptor del archivo
    lea ecx, [ebp - 5]      ; Dirección del buffer (1 caracter)
    mov edx, 1              ; Tamaño caracter
    int 0x80

    test eax, eax
    js .error_lectura
    jz .fin_ciclo_lectura

    ; Imprimir caracter leído
    mov byte [ebp - 6], 0
    lea ebx, [ebp - 5]
    push ebx
    call print_str
    add esp, 4
    jmp .ciclo_lectura

.error_lectura:
.fin_ciclo_lectura:
    mov eax, 6
    mov ebx, [ebp - 4]
    int 0x80
    jmp .salir

.error_apertura:
    push msg_error_2
    call print_str
    add esp, 4
    push dword [ebp + 12]
    call print_str
    add esp, 4
    jmp .salir

.error_1:
    push msg_error_1
    call print_str
    add esp, 4

.salir:
    add esp, 6
    mov esp, ebp
    pop ebp
    mov eax, 1
    xor ebx, ebx
    int 0x80
