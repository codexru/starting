; -----------------------------------------------------------------------------
; Programa: recursion_demo.asm
; Descripción: Implementación de la función Factorial mediante recursión.
; Diseñado para observar el crecimiento del stack en GDB.
; -----------------------------------------------------------------------------

section .text
    global _start

_start:
    mov rdi, 5          ; Calcular factorial de 5
    call factorial

    ; El resultado final está en RAX (5! = 120)
    ; Para verificarlo en GDB: p $rax

    mov rax, 60         ; sys_exit
    xor rdi, rdi
    syscall

; --- Función Factorial ---
factorial:
    ; Prologo de la función: crear stack frame
    push rbp
    mov rbp, rsp

    ; Caso base: si n <= 1, retornar 1
    cmp rdi, 1
    jle base_case

    ; Caso recursivo: n * fact(n - 1)
    ; Guardamos n en el stack porque el siguiente CALL sobrescribirá RDI
    push rdi

    dec rdi             ; n - 1
    call factorial     ; Llamada recursiva

    ; Al volver, el resultado de fact(n-1) está en RAX
    pop rdi            ; Recuperamos n original
    imul rax, rdi       ; RAX = RAX * n

    jmp func_exit

base_case:
    mov rax, 1         ; Retornar 1

func_exit:
    ; Epilogo de la función
    mov rsp, rbp       ; Limpiar variables locales si las hubiera
    pop rbp            ; Restaurar RBP anterior
    ret
