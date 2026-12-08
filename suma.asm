section .data
    a dd 4
    b dd 5
    c dd ?

section .text
suma:
    push ebp
    mov ebp, esp
    sub esp, 4

    mov eax, [ebp + 8]
    mov ebx, [ebp + 12]
    add eax, ebx
    mov [ebp - 4], eax
    mov [ebp + 16], eax

    mov esp, ebp
    pop ebp
    ret
