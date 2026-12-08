;; @brief Función que procesa un arreglo de tamaño n y dice cuáles son primos
;; @param arr = [ebp+8] = dirección base del arreglo
;; @param n = [ebp+12] = tamaño del arreglo
;; @return No devuelve valor
extern es_primo
extern print_int
extern print_str

section .data
    msg_si db " SI es primo", 10, 0
    msg_no db " No es primo", 10, 0

section .text
indicar_primos:
    push ebp
    mov ebp, esp
    push esi
    push ebx

    mov esi, 0
    mov ebx, [ebp + 8]

.inicio_ciclo:
    cmp esi, [ebp + 12]
    jge .end

    mov eax, [ebx + esi * 4]    ; eax = arr[i]
    push eax
    call es_primo
    add esp, 4

    cmp eax, 1
    je .print_si

.print_no:
    push dword [ebx + esi * 4]
    call print_int
    add esp, 4

    push msg_no
    call print_str
    add esp, 4
    jmp .sig_ciclo

.print_si:
    push dword [ebx + esi * 4]
    call print_int
    add esp, 4

    push msg_si
    call print_str
    add esp, 4

.sig_ciclo:
    inc esi
    jmp .inicio_ciclo

.end:
    pop ebx
    pop esi
    mov esp, ebp
    pop ebp
    ret
