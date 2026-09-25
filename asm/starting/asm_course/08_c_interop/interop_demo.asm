; -----------------------------------------------------------------------------
; Programa: interop_demo.asm
; Descripción: Función de Assembly para ser llamada desde C.
; Calcula la suma de un array de enteros.
; -----------------------------------------------------------------------------

section .text
    global sum_array    ; Hacemos la función visible para el linker de C

sum_array:
    ; Argumentos según la ABI de Linux x86_64:
    ; RDI: Puntero al inicio del array (void *array)
    ; RSI: Número de elementos (size_t n)

    xor rax, rax        ; rax = 0 (acumulador de la suma)
    xor rcx, rcx        ; rcx = 0 (índice del bucle)

.loop:
    cmp rcx, rsi        ; ¿Hemos procesado todos los elementos?
    je .done

    add rax, [rdi + rcx * 8] ; Sumamos el elemento actual (8 bytes por quadword)
    inc rcx                  ; Siguiente elemento
    jmp .loop

.done:
    ; El resultado ya está en RAX, que es donde C espera el valor de retorno.
    ret
