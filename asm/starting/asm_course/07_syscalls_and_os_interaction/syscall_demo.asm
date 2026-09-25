; -----------------------------------------------------------------------------
; Programa: syscall_demo.asm
; Descripción: Implementación de un programa "echo".
; Lee entrada del usuario desde stdin y la escribe inmediatamente en stdout.
; Demuestra el uso de sys_read y sys_write en un bucle.
; -----------------------------------------------------------------------------

section .bss
    ; Reservamos un buffer de 1024 bytes para almacenar la entrada del usuario.
    buffer resb 1024

section .text
    global _start

_start:
    ; --- BUCLE DE LECTURA/ESCRITURA ---
.read_loop:
    ; PASO 1: Leer desde stdin (sys_read)
    ; RAX: 0 = sys_read
    ; RDI: 0 = stdin
    ; RSI: dirección del buffer
    ; RDX: tamaño del buffer
    mov rax, 0
    mov rdi, 0
    mov rsi, buffer
    mov rdx, 1024
    syscall

    ; Verificar si hubo error o se llegó al final del archivo (EOF)
    ; sys_read devuelve el número de bytes leídos en RAX.
    ; Si RAX < 0, hubo un error. Si RAX == 0, es EOF (Ctrl+D).
    cmp rax, 0
    jl .handle_error     ; Si rax < 0, salto a error
    je .exit            ; Si rax == 0, salir del programa

    ; Guardamos la cantidad de bytes leídos en un registro seguro (RBX)
    ; ya que la siguiente syscall sobrescribirá RAX.
    mov rbx, rax

    ; PASO 2: Escribir en stdout (sys_write)
    ; RAX: 1 = sys_write
    ; RDI: 1 = stdout
    ; RSI: dirección del buffer
    ; RDX: cantidad de bytes a escribir (lo que leímos en RBX)
    mov rax, 1
    mov rdi, 1
    mov rsi, buffer
    mov rdx, rbx
    syscall

    ; Volvemos al inicio del bucle para leer más
    jmp .read_loop

.handle_error:
    ; En un programa real, imprimiríamos un mensaje de error.
    ; Aquí simplemente salimos con código de error 1.
    mov rax, 60         ; sys_exit
    mov rdi, 1          ; error status
    syscall

.exit:
    ; Salida limpia
    mov rax, 60         ; sys_exit
    xor rdi, rdi        ; status 0
    syscall
