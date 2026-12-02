global print_int
extern print_str
extern int_to_str
section .text
print_int:
    ;prologo
    push ebp
    mov ebp, esp
    sub esp, 12

    ;int_to_str(num,buffer)
    mov eax, [ebp+8]
    lea edx, [ebp-1]
    push edx
    call int_to_str

    ;print_str(buffer)
    add esp, 4
    push edx
    call print_str

    ;final
    add esp, 4
    mov esp, ebp
    pop ebp
    ret