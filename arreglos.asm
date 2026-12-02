section .data
    arr dd ?,?,?,?,?

section .text
    global _start

_start:
    .
    .
    push dword 5
    push arr
    call f
    .
    .
    mov eax, 1     |
    xor ebx, ebx   {} exit 0
    int 0x80       |

    ;;@param a, la direccion de memoria de a[0]
    ;;@param tam, el tamaño del arreglo
    ;;@return no devuelve nada
    ;;Argumentos
    ;;[ebp+8] = a
    ;;[ebp+12] = tam

    _f:
        push ebp
        mov ebp, esp
        sub esp, [ebp+12]
        .
        .
        add esp, [ebp+12]
        mov esp, ebp
        pop ebp
        ret