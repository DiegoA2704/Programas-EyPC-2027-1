section .text
    global es_primo

es_primo:
    push ebp
    mov ebp, esp
    push esi
    sub esp, 4

    mov eax, dword[ebp+12]
    cmp eax, 1
    jle .return_false

    mov esi, 2

.while_loop:
    mov eax, dword[ebp+12]
    xor edx, edx
    mov ecx, 2
    div ecx

    cmp esi, eax
    jg .return_false

    mov eax, dword[ebp+12]
    xor edx, edx
    div esi

    cmp edx, 0
    je .es_cero

    mov byte[ebp-8], 0
    jmp .t1

.es_cero:
    mov byte[ebp-8], 1

.t1:
    cmp byte[ebp-8], 0
    jne .return_false
    inc esi
    jmp .while_loop

.return_true:
    mov dword[ebp+8], 1
    jmp .end

.return_false:
    mov dword[ebp+8], 0

.end:
    add esp, 4
    pop esi
    mov esp, ebp
    pop ebp
    ret