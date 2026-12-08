global str_rev
extern str_len
section .text

; @param str [ebp+8]
; @return str en eax
str_rev:
    push ebp
    mov ebp, esp
    push esi
    sub esp, 16

    mov esi, [ebp + 8]
    push esi
    call str_len
    add esp, 4

    mov [ebp - 8], eax      ; len
    mov dword [ebp - 12], 0 ; left = 0
    mov eax, [ebp - 8]
    dec eax
    mov [ebp - 16], eax     ; right = len - 1

.start:
    mov eax, [ebp - 12]
    cmp eax, [ebp - 16]
    jge .end

    mov ecx, [ebp - 12]
    movzx eax, byte [esi + ecx]
    mov [ebp - 20], eax     ; tmp = str[left]

    mov edx, [ebp - 16]
    mov al, [esi + edx]
    mov [esi + ecx], al     ; str[left] = str[right]

    mov eax, [ebp - 20]
    mov [esi + edx], al     ; str[right] = tmp

    inc dword [ebp - 12]    ; left++
    dec dword [ebp - 16]    ; right--
    jmp .start

.end:
    mov eax, [ebp + 8]
    mov esp, ebp
    pop ebp
    ret
