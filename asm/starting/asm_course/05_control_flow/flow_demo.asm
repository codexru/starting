; -----------------------------------------------------------------------------
; Programa: flow_demo.asm
; Descripción: Demostración de saltos condicionales (IF/ELSE) y bucles (LOOP).
; -----------------------------------------------------------------------------

section .text
    global _start

_start:
    ; --- PARTE 1: El IF / ELSE ---
    ; Queremos hacer: if (rax == 10) { rbx = 1 } else { rbx = 0 }

    mov rax, 10             ; Valor a comparar
    mov rcx, 10             ; Valor de referencia

    cmp rax, rcx            ; Comparar RAX y RCX
    jne es_diferente        ; Jump if Not Equal: Si NO son iguales, salta a 'es_diferente'

    ; Bloque IF (son iguales)
    mov rbx, 1              ; RBX = 1
    jmp fin_if             ; Saltamos al final para no ejecutar el ELSE

es_diferente:
    ; Bloque ELSE (son diferentes)
    mov rbx, 0              ; RBX = 0

fin_if:
    ; Ahora RBX contiene el resultado de nuestra decisión.

    ; --- PARTE 2: El BUCLE (LOOP) ---
    ; Queremos hacer un bucle que sume los números del 5 al 1.
    ; Total = 5 + 4 + 3 + 2 + 1 = 15

    xor rax, rax            ; RAX = 0 (Aquí guardaremos la suma total)
    mov rcx, 5              ; RCX = 5 (Nuestro contador)

bucle:
    add rax, rcx            ; Sumamos el valor actual de RCX a RAX
    dec rcx                 ; Restamos 1 al contador (RCX = RCX - 1)

    cmp rcx, 0              ; ¿Ya llegamos a cero?
    jg bucle                ; Jump if Greater: Si RCX > 0, salta de vuelta a 'bucle'

    ; Al final, RAX debería valer 15.

    ; Salida limpia
    mov rax, 60
    xor rdi, rdi
    syscall
