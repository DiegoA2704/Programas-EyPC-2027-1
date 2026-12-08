;; @details Abre un archivo cuyo nombre se recibe en argv
;; @param argc [ebp+4]
;; @param argv [ebp+8]
extern print_str
global _start

section .data
    nl db 10, 0
    msg_args db "Faltan argumentos", 0
    msg_err_open db "No se pudo abrir el archivo", 0
    msg_ok db "Se pudo abrir correctamente", 0

section .text
_start:
    push ebp
    mov ebp, esp

    mov eax, [ebp + 4]      ; eax = argc
    cmp eax, 2
    jl .error_args

    mov ebx, [ebp + 12]     ; argv[1]
    mov eax, 5              ; sys_open
    mov ecx, 0              ; O_RDONLY
    int 0x80

    test eax, eax
    js .error_open

    push msg_ok
    call print_str
    add esp, 4

    mov edi, eax            ; descriptor
    mov eax, 6              ; sys_close
    mov ebx, edi
    int 0x80
    jmp .end

.error_open:
    push msg_err_open
    call print_str
    add esp, 4
    mov eax, 1
    mov ebx, -1
    int 0x80

.error_args:
    push msg_args
    call print_str
    add esp, 4
    mov eax, 1
    mov ebx, -1
    int 0x80

.end:
    mov esp, ebp
    pop ebp
    mov eax, 1
    xor ebx, ebx
    int 0x80
