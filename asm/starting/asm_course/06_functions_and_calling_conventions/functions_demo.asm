; -----------------------------------------------------------------------------
; Programa: functions_demo.asm
; Descripción: Demostración de funciones, paso de parámetros (ABI) y uso de CALL/RET.
; -----------------------------------------------------------------------------

section .text
    global _start

; --- FUNCIÓN: sumar ---
; Recibe: RDI (número 1), RSI (número 2)
; Devuelve: RAX (resultado)
sumar:
    push rbp            ; Guardamos el base pointer antiguo (buena práctica)
    mov rbp, rsp        ; Establecemos el nuevo base pointer para esta función

    mov rax, rdi        ; Movemos el primer argumento (RDI) a RAX
    add rax, rsi        ; Sumamos el segundo argumento (RSI) a RAX

    ; El resultado ya está en RAX, que es el registro de retorno estándar.

    pop rbp             ; Restauramos el base pointer antiguo
    ret                 ; Vuelve a la dirección guardada en el tope del Stack

_start:
    ; --- Llamada a la función 'sumar' ---
    ; Queremos sumar 15 + 27

    mov rdi, 15         ; 1er argumento: RDI = 15
    mov rsi, 27         ; 2do argumento: RSI = 27

    call sumar          ; 1. Guarda RIP en Stack, 2. Salta a 'sumar'

    ; Al volver del 'ret', el resultado de la suma está en RAX.
    ; RAX ahora vale 42.

    ; Salida limpia
    mov rax, 60         ; sys_exit
    xor rdi, rdi        ; status = 0
    syscall
