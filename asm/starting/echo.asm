section .bss
    buffer resb 64          ; Reservamos 64 bytes para el input del usuario

section .text
    global _start

_start:
    ; --- PASO 1: Leer la entrada del usuario (sys_read) ---
    mov rax, 0              ; syscall: sys_read
    mov rdi, 0              ; fd: stdin (teclado)
    mov rsi, buffer         ; dirección donde guardar los datos
    mov rdx, 64             ; máximo de bytes a leer
    syscall

    ; El valor retornado en rax es la cantidad real de bytes leídos.
    ; Guardamos este valor en rbx para usarlo después en el write.
    mov rbx, rax

    ; --- PASO 2: Imprimir lo que se leyó (sys_write) ---
    mov rax, 1              ; syscall: sys_write
    mov rdi, 1              ; fd: stdout (pantalla)
    mov rsi, buffer         ; dirección de los datos a imprimir
    mov rdx, rbx            ; cantidad de bytes leídos previamente
    syscall

    ; --- PASO 3: Salir del programa (sys_exit) ---
    mov rax, 60             ; syscall: sys_exit
    xor rdi, rdi            ; código de salida 0
    syscall
