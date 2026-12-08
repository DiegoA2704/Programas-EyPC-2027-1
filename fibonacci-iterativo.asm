;; @details Calcula la serie de Fibbonacci hasta el n-ésimo término
;; @param n = [ebp+8] = número de términos
;; @return no retorna nada
extern print_int
extern print_str

section .data
    salto_linea db 10, 0

section .text
fibbonacci:
    push ebp
    mov ebp, esp
    push esi
    sub esp, 4

    mov ecx, [ebp + 8]
    cmp ecx, 0              ; if (n <= 0)
    jle .end

    mov eax, 0              ; a = 0
    mov ebx, 1              ; b = 1
    mov esi, 0              ; i = 0

.begin_f:
    cmp esi, [ebp + 8]
    jge .end

    push eax
    call print_int
    add esp, 4

    push salto_linea
    call print_str
    add esp, 4

    mov eax, [ebp - 8]      ; Nota: en el apunte se restaura a o se suma a+b
    add eax, ebx            ; a + b
    mov dword [ebp - 4], eax ; temp = a + b
    mov eax, ebx            ; a = b
    mov ebx, dword [ebp - 4] ; b = temp

    inc esi                 ; i++
    jmp .begin_f

.end:
    pop esi
    mov esp, ebp
    pop ebp
    ret
