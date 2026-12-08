;; esi = i
;; edi = j
;; ebx = a
bubble_sort:
    push ebp
    mov ebp, esp
    push edi
    push esi
    push ebx

    mov ebx, [ebp + 8]      ; ebx = &a
    mov esi, 0              ; i = 0
    mov edx, [ebp + 12]     ; tam
    dec edx                 ; t1 = n - 1

.begin_w1:
    cmp esi, edx            ; t2 = i < t1
    jge .end_w1

    mov edi, 0              ; j = 0
    mov ecx, edx
    sub ecx, esi            ; t3 = t1 - i

.begin_w2:
    cmp edi, ecx            ; t4 = j < t3
    jge .end_w2

    mov eax, [ebx + edi * 4]        ; a[j]
    push edx
    mov edx, [ebx + edi * 4 + 4]    ; a[j+1]
    cmp eax, edx
    jle .end_cmp

    mov [ebx + edi * 4], edx        ; a[j] = a[j+1]
    mov [ebx + edi * 4 + 4], eax    ; a[j+1] = tmp

.end_cmp:
    pop edx
    inc edi
    jmp .begin_w2

.end_w2:
    inc esi
    jmp .begin_w1

.end_w1:
    pop ebx
    pop esi
    pop edi
    mov esp, ebp
    pop ebp
    ret
