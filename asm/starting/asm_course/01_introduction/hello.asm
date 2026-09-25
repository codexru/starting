; -----------------------------------------------------------------------------
; Programa: hello.asm
; Descripción: Imprime "Hola Mundo" en la terminal usando syscalls de Linux x86_64.
; -----------------------------------------------------------------------------

section .data
    ; Definimos la cadena de texto.
    ; 10 es el código ASCII para el salto de línea (\n).
    msg db "Hola Mundo desde Assembly!", 10

    ; Calculamos la longitud de la cadena automáticamente.
    ; ($ - msg) significa: "posición actual menos posición donde empezó msg".
    msg_len equ $ - msg

section .text
    global _start        ; Punto de entrada obligatorio para el linker (ld)

_start:
    ; --- PASO 1: Imprimir el mensaje (sys_write) ---
    ; Para llamar a una syscall en x86_64, ponemos los argumentos en registros específicos:
    ; RAX: Número de la syscall (1 = sys_write)
    ; RDI: Primer argumento (File Descriptor: 1 = stdout / terminal)
    ; RSI: Segundo argumento (Puntero al mensaje en memoria)
    ; RDX: Tercer argumento (Longitud del mensaje en bytes)

    mov rax, 1          ; syscall: sys_write
    mov rdi, 1          ; fd: stdout
    mov rsi, msg        ; buffer: dirección de nuestro texto
    mov rdx, msg_len    ; count: longitud del texto
    syscall             ; ¡Llamada al kernel!

    ; --- PASO 2: Salir del programa limpiamente (sys_exit) ---
    ; Si no hacemos esto, el programa intentará seguir ejecutando basura
    ; en la memoria y dará un "Segmentation Fault".

    mov rax, 60         ; syscall: sys_exit
    mov rdi, 0          ; status: 0 (indica que todo salió bien)
    syscall             ; ¡Llamada al kernel!
