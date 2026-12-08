;; @details Calcula el factorial de un número n
;; @param n = [ebp+8]
;; @return eax
factorial:
    push ebp
    mov ebp, esp

    mov eax, [ebp + 8]      ; eax = n
    cmp eax, 0
    je .ret_1
    cmp eax, 1
    je .ret_1

    dec eax
    push eax
    call factorial          ; factorial(n-1)
    add esp, 4
    imul eax, [ebp + 8]     ; eax = n * factorial(n-1)
    jmp .end

.ret_1:
    mov eax, 1

.end:
    mov esp, ebp
    pop ebp
    ret


;; @details Calcula Fibonacci hasta el n-ésimo término recursivo
;; @param num = [ebp+8]
;; @return eax
Fibonacci:
    push ebp
    mov ebp, esp

    mov eax, [ebp + 8]      ; eax = num
    cmp eax, 1              ; num <= 1 retorna num
    jle .end

    dec eax
    push eax
    call Fibonacci
    add esp, 4
    push eax                ; Guarda resultado Fibonacci(num-1)

    mov eax, [ebp + 8]
    sub eax, 2              ; eax = num - 2
    push eax
    call Fibonacci
    add esp, 4

    pop edx                 ; Recupera Fibonacci(num-1) en edx
    add eax, edx

.end:
    mov esp, ebp
    pop ebp
    ret
