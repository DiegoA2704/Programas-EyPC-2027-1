; @details función para leer un entero
; @param dir eax
scan_int:
    push ebp
    mov ebp, esp
    push esi
    push ebx
    push edi

    mov edi, eax            ; respalda la dir
    sub esp, 16

    mov eax, 3              ; # de syscall para sys_read
    mov ebx, 0              ; stdin
    mov ecx, ebp
    sub ecx, 16             ; ecx apunta a [ebp-16]
    mov edx, 12
    int 0x80

    xor eax, eax
    mov esi, ebp
    sub esi, 16             ; apunta al inicio de los datos leídos en el buffer
    xor ebx, ebx            ; bandera signo

    mov dl, byte [esi]
    cmp dl, '-'
    jne .l1
    mov ebx, 1              ; activa bandera negativo
    inc esi                 ; avanza al siguiente carácter

.l1:
    movzx edx, byte [esi]
    cmp edx, 10             ; Comprueba salto de línea
    je .l2
    cmp edx, 0              ; Comprueba fin de cadena
    je .l2
    sub edx, '0'            ; Convierte de ASCII a valor numérico
    imul eax, eax, 10       ; Multiplica acumulador actual por 10
    add eax, edx            ; Suma el nuevo dígito
    inc esi                 ; Siguiente carácter
    jmp .l1

.l2:
    cmp ebx, 1
    jne .l3
    neg eax

.l3:
    mov [edi], eax
    add esp, 16
    pop edi
    pop ebx
    pop esi
    mov esp, ebp
    pop ebp
    ret
