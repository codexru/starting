; -----------------------------------------------------------------------------
; Programa: instructions_demo.asm
; Descripción: Demostración de instrucciones aritméticas, lógicas y LEA.
; -----------------------------------------------------------------------------

section .data
    valor1 dq 10                ; 'dq' = Define Quad-word (8 bytes)
    valor2 dq 20

section .text
    global _start

_start:
    ; --- 1. Aritmética ---
    mov rax, [valor1]           ; RAX = 10
    add rax, [valor2]           ; RAX = 10 + 20 = 30
    inc rax                     ; RAX = 31
    sub rax, 1                  ; RAX = 30

    ; --- 2. Lógica ---
    mov rbx, 0x0F                ; RBX = 00001111 (en binario)
    mov rcx, 0x10                ; RCX = 00010000 (en binario)

    mov rax, rbx                ; RAX = 00001111
    or rax, rcx                 ; RAX = 00011111 (Combina los bits)

    mov rax, rbx                ; RAX = 00001111
    and rax, rcx                ; RAX = 00000000 (No comparten bits activos)

    xor rax, rax                ; RAX = 0 (Limpiar registro)

    ; --- 3. El poder de LEA ---
    ; Imagina que tenemos una base y queremos calcular una dirección.
    mov rbx, 0x1000             ; RBX = Dirección base ficticia
    mov rcx, 5                  ; RCX = Índice

    ; Queremos calcular: Base + (Indice * 8) + 10
    ; LEA NO accede a la memoria, solo hace el cálculo matemático.
    lea rax, [rbx + rcx * 8 + 10]
    ; RAX ahora vale: 0x1000 + (5 * 8) + 10 = 0x1000 + 40 + 10 = 0x1032 (en hex)

    ; Salida limpia
    mov rax, 60
    xor rdi, rdi
    syscall
