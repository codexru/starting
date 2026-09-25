; -----------------------------------------------------------------------------
; Programa: sorting_demo.asm
; Descripción: Implementación de un Bubble Sort básico.
; Demuestra el uso de bucles anidados, comparaciones y acceso a arrays.
; -----------------------------------------------------------------------------

section .data
    ; Array de 5 números enteros (cada uno de 8 bytes / quadword)
    array dq 5, 2, 9, 1, 5
    array_len equ 5

section .text
    global _start

_start:
    ; Usamos RBX como índice externo y RCX como índice interno
    mov rbx, 0          ; i = 0

outer_loop:
    mov rcx, 0          ; j = 0
    mov rdx, array_len  ; Límite del bucle interno
    dec rdx            ; j < len - 1

inner_loop:
    ; Comparar array[j] y array[j+1]
    ; Calculamos la dirección de array[j]
    mov rax, [array + rcx * 8]
    mov rsi, [array + (rcx + 1) * 8]

    cmp rax, rsi
    jle no_swap         ; Si rax <= rsi, no intercambiamos

    ; Intercambio (Swap)
    mov [array + rcx * 8], rsi
    mov [array + (rcx + 1) * 8], rax

no_swap:
    inc rcx             ; j++
    cmp rcx, rdx
    jl inner_loop       ; Si j < len - 1, repetir bucle interno

    inc rbx             ; i++
    cmp rbx, array_len
    jl outer_loop       ; Si i < len, repetir bucle externo

    ; Salida limpia
    mov rax, 60
    xor rdi, rdi
    syscall
