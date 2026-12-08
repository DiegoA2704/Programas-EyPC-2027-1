extern print_str
global _start

section .data
    nl db 10, 0
    msg db "Faltan argumentos", 0

section .text
_start:
    push ebp
    mov ebp, esp
    sub esp, 4

    mov eax, [ebp + 4]      ; eax = argc
    cmp eax, 2
    jge .mostrar_args

    push msg
    call print_str
    add esp, 4
    mov eax, 1
    mov ebx, -1
    int 0x80

.mostrar_args:
    mov dword [ebp - 4], 0

.b_w:
    mov eax, [ebp + 4]
    cmp eax, [ebp - 4]
    jle .e_w

    mov ebx, [ebp - 4]
    lea ecx, [ebp + ebx * 4 + 8]
    push eax
    push dword [ecx]
    call print_str
    add esp, 4

    push nl
    call print_str
    add esp, 4

    inc dword [ebp - 4]
    pop eax
    jmp .b_w

.e_w:
    mov eax, 1
    xor ebx, ebx
    int 0x80
