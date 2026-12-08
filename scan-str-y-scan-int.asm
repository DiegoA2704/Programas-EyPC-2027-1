extern str_to_int

; scan_str(&str, len: int)
; @param str [ebp+8]
; @param len [ebp+12]
scan_str:
    push ebp
    mov ebp, esp

    mov eax, 3
    mov ebx, 0
    mov ecx, [ebp + 8]
    mov edx, [ebp + 12]
    int 0x80

    mov esp, ebp
    pop ebp
    ret

; scan_int(&num)
scan_int:
    push ebp
    mov ebp, esp
    sub esp, 12

    lea eax, [ebp - 12]
    push dword 12
    push eax
    call scan_str
    add esp, 8

    lea eax, [ebp - 12]
    push eax
    push dword [ebp + 8]
    call str_to_int
    add esp, 8

    mov esp, ebp
    pop ebp
    ret
