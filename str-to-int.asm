; @param &num [ebp+8]
; @param &str [ebp+12]
str_to_int:
    push ebp
    mov ebp, esp
    push esi
    push ebx
    push edi

    lea esi, [ebp + 12]     ; carga dirección de str desde [ebp+12]
    mov esi, [esi]          ; esi apunta al inicio de los caracteres de la cadena

    xor eax, eax
    xor ebx, ebx            ; ebx será lo que nos indique si es negativo o no

    mov dl, byte [esi]
    cmp dl, '-'
    jne .l1
    mov ebx, 1              ; se activa con 1 para indicar que es negativo
    inc esi

.l1:
    movzx edx, byte [esi]
    cmp edx, 0              ; Compara para saber si el carácter es el fin de cadena
    je .l2
    cmp edx, 10             ; Compara para saber si el carácter es salto de línea
    je .l2
    sub edx, '0'            ; Convierte a ASCII
    imul eax, eax, 10
    add eax, edx
    inc esi
    jmp .l1

.l2:
    cmp ebx, 1
    jne .l3
    neg eax                 ; aplica el signo en caso de serlo

.l3:
    lea edi, [ebp + 8]
    mov edi, [edi]
    mov [edi], eax          ; Se guarda el int en la dirección &num

    pop edi
    pop ebx
    pop esi
    mov esp, ebp
    pop ebp
    ret
