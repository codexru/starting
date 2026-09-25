; -----------------------------------------------------------------------------
; Programa: memory_demo.asm
; Descripción: Demostración de acceso a memoria RAM y uso del Stack.
; -----------------------------------------------------------------------------

default rel

section .data
    ; Definimos un número entero (4 bytes)
    numero dd 42               ; 'dd' significa Define Double-word (4 bytes)

    ; Definimos un array de 4 enteros (16 bytes en total)
    mi_array dd 10, 20, 30, 40

section .text
    global _start

_start:
    ; --- 1. Acceso a una variable simple ---
    mov rax, [numero]           ; RAX = valor de la variable 'numero' (42)
    ; Nota: Como 'numero' es dd (32 bits), RAX tendrá el 42 en la parte baja.

    ; --- 2. El Stack (La Pila) ---
    ; Imaginemos que RAX tiene un valor importante que no queremos perder.
    mov rax, 12345              ; RAX = 12345

    push rax                    ; Guardamos 12345 en el Stack. RSP baja.

    mov rax, 0                  ; Borramos RAX para usarlo en otra cosa.
    add rax, 10                 ; RAX = 10

    pop rax                     ; Recuperamos el valor del tope del Stack.
    ; Ahora RAX vuelve a valer 12345. RSP sube.

    ; --- 3. Acceso a un Array ---
    ; Queremos obtener el tercer elemento del array (índice 2, valor 30).
    mov rbx, mi_array           ; RBX = dirección base del array
    mov rcx, 2                  ; RCX = índice 2

    ; Usamos la fórmula: [Base + Índice * Escala]
    ; Escala es 4 porque cada 'dd' ocupa 4 bytes.
    mov eax, [rbx + rcx * 4]    ; EAX = valor en (mi_array + 2*4) = 30

    ; Salida limpia
    mov rax, 60
    xor rdi, rdi
    syscall
