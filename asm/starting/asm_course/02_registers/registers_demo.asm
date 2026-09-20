; -----------------------------------------------------------------------------
; Programa: registers_demo.asm
; Descripción: Demostración de manipulación de registros y sub-registros.
; Este programa no imprime nada, está diseñado para ser analizado con GDB.
; -----------------------------------------------------------------------------

section .text
    global _start

_start:
    ; --- 1. Manipulación Básica ---
    mov rax, 100        ; Ponemos 100 en RAX
    mov rbx, 200        ; Ponemos 200 en RBX
    add rax, rbx        ; RAX = RAX + RBX (Ahora RAX vale 300)

    ; --- 2. Jugando con Sub-registros ---
    ; Vamos a poner un valor grande en RAX y ver cómo afectan los pequeños.
    mov rax, 0x1234567812345678  ; Valor hexadecimal de 64 bits

    mov eax, 0xABCDEF00          ; Cambiamos solo los 32 bits inferiores
    ; NOTA: Al hacer esto, los 32 bits superiores de RAX se borran (se vuelven 0).
    ; RAX ahora valdrá 0x00000000ABCDEF00

    mov ax, 0x1234                ; Cambiamos solo los 16 bits inferiores
    ; RAX ahora valdrá 0x00000000ABCDEF34 (aproximadamente, depende del valor previo)

    ; --- 3. Operación Lógica Simple ---
    mov rcx, 1          ; RCX = 1
    xor rcx, rcx        ; XOR un registro consigo mismo siempre da 0.
                        ; Es la forma más rápida de "limpiar" un registro.

    ; Salida limpia del programa
    mov rax, 60         ; sys_exit
    xor rdi, rdi        ; rdi = 0 (usando XOR para limpiar el registro)
    syscall
