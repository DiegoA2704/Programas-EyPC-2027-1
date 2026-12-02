extern print_int
extern print_str
section .text
    global print_array

print_array:
    ;;@param a, la direccion de memoria de a[0]
    ;;@param t, tamaño del array
    ;;@return no devuelve nada
    ;;Argumentos
    ;;[ebp+8] = a
    ;;[ebp+12] = t
    ;;esi = i
    ;;ebx = a

    push ebp
    mov ebp, esp
    push esi
    push ebx

    mov esi, 0
    mov ebx, [ebp+8]

.begin_print:
    cmp esi, [ebp+12]
    jge .end_print
    mov eax, 4
    mul esi

    mov ecx, [ebp+8]
    add ecx, eax
    push dword[ecx]
    call print_int
    add esp, 4 ; Se saca dword[ecx]
    push dword 2
    push str1
    call print_str
    add esp, 8

    inc esi
    jmp .begin_print
.end_print
    pop edx
    pop esi
    mov esp, ebp
    pop ebp
    ret

section .data
    str1 db ", "