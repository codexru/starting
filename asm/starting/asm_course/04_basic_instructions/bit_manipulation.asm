; -----------------------------------------------------------------------------
; Programa: bit_manipulation.asm
; Descripción: Demostración de operaciones bitwise (AND, OR, XOR, NOT, SHL, SHR).
; Este programa es ideal para analizar con GDB y ver cómo cambian los bits.
; -----------------------------------------------------------------------------

section .text
    global _start

_start:
    ; --- 1. AND (Máscara de bits) ---
    ; Queremos aislar los últimos 4 bits de un número.
    mov rax, 0xABCD1234    ; Valor inicial
    mov rbx, 0x0000000F    ; Máscara: solo los últimos 4 bits son 1
    and rax, rbx           ; RAX = RAX & RBX -> RAX ahora vale 0x00000004

    ; --- 2. OR (Activar bits) ---
    ; Queremos forzar que el bit 0 y el bit 4 sean 1.
    mov rax, 0x00000000    ; Empezamos en 0
    mov rbx, 0x00000011    ; Binario: ...00010001
    or rax, rbx            ; RAX = RAX | RBX -> RAX ahora vale 0x11

    ; --- 3. XOR (Inversión / Limpieza) ---
    ; XOR un registro consigo mismo siempre da 0.
    mov rax, 0xDEADBEEF
    xor rax, rax           ; RAX = 0

    ; --- 4. NOT (Inversión total) ---
    mov rax, 0x000000000000000F ; 15 en decimal
    not rax                    ; Invierte todos los bits (Crea un número muy grande)

    ; --- 5. Desplazamientos (Shifts) ---
    ; SHL (Shift Left) multiplica por 2 por cada posición.
    mov rax, 5                 ; Binario: 0000 0101
    shl rax, 1                 ; RAX = 10 (Binario: 0000 1010)
    shl rax, 2                 ; RAX = 40 (Multiplica por 2^2)

    ; SHR (Shift Right) divide por 2 por cada posición.
    mov rax, 40                ; Binario: 0010 1000
    shr rax, 3                 ; RAX = 5 (40 / 2^3)

    ; Salida limpia
    mov rax, 60
    xor rdi, rdi
    syscall
