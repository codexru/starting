# 📚 Módulo 4: Instrucciones Básicas (El Vocabulario)

Hasta ahora hemos usado principalmente `MOV`, `PUSH` y `POP`. Pero Assembly tiene cientos de instrucciones. En este módulo aprenderemos las más importantes para manipular datos.

## 1. Aritmética Básica

### 🔍 Deep Dive: La ALU (Arithmetic Logic Unit)
Instrucciones como `ADD`, `SUB`, `AND` y `OR` no son magia; son circuitos electrónicos físicos en la CPU llamados **ALU**. Estas operaciones son las más rápidas del procesador porque se ejecutan en un solo ciclo de reloj. 

Dato curioso: la instrucción `SUB` es en realidad una `ADD` donde el segundo operando ha sido invertido mediante el Complemento a Dos. La CPU no tiene un "circuitos de resta" separado, sino que suma el número negativo.

Estas instrucciones modifican el valor de un registro o una posición de memoria.

| Instrucción | Operación | Ejemplo | Resultado |
| :--- | :--- | :--- | :--- |
| **ADD** | Suma | `add rax, rbx` | `rax = rax + rbx` |
| **SUB** | Resta | `sub rax, 5` | `rax = rax - 5` |
| **INC** | Incremento | `inc rax` | `rax = rax + 1` |
| **DEC** | Decremento | `dec rax` | `rax = rax - 1` |
| **MUL** | Multiplicación | `mul rbx` | `rax = rax * rbx` (Usa RAX implícitamente) |
| **DIV** | División | `div rbx` | `rax = rax / rbx` (Resultado en RAX, resto en RDX) |

**⚠️ Ojo con MUL y DIV (Trampas Comunes)**: Estas instrucciones son "especiales" porque usan registros fijos. 
1. `MUL` siempre multiplica el valor de `RAX` por el operando.
2. `DIV` requiere que el dividendo esté en `RAX` y que `RDX` esté limpio (en 0 o con signo extendido). Si olvidas limpiar `RDX` antes de un `div`, el programa lanzará una excepción de "Integer Overflow" y crasheará.


## 2. Operaciones Lógicas (Bitwise)

Estas trabajan a nivel de bits (0 y 1). Son increíblemente rápidas y se usan para optimizar código.

| Instrucción | Operación | Ejemplo | Uso común |
| :--- | :--- | :--- | :--- |
| **AND** | Y lógico | `and rax, 0x0F` | "Máscara" para limpiar bits. |
| **OR** | O lógico | `or rax, rbx` | Activar bits específicos. |
| **XOR** | O exclusivo | `xor rax, rax` | Poner un registro a cero (más rápido que `mov`). |
| **NOT** | Inversión | `not rax` | Invierte todos los bits (0$\rightarrow$1, 1$\rightarrow$0). |

## 3. La joya de la corona: `LEA` (Load Effective Address)

`LEA` es la instrucción que más confunde a los principiantes. Su nombre dice "Carga la dirección efectiva".

### 🔍 Deep Dive: El Truco del AGU
¿Por qué usar `LEA` para hacer matemáticas si ya tenemos `ADD` y `MUL`? Porque `LEA` no usa la ALU (Arithmetic Logic Unit), sino el **AGU (Address Generation Unit)**. 

El AGU es un circuito especializado en calcular direcciones de memoria rápidamente. Al usar `LEA`, puedes realizar una multiplicación (por 2, 4 u 8) y dos sumas en un solo ciclo de reloj, sin afectar los flags de `RFLAGS`. Es, esencialmente, un "hack" para hacer cálculos matemáticos ultrarrápidos.

**La diferencia clave:**
- `mov rax, [rbx + 4]` $\rightarrow$ Ve a la dirección `rbx+4` y trae el **valor** que hay dentro.
- `lea rax, [rbx + 4]` $\rightarrow$ Calcula la dirección `rbx+4` y guarda **esa dirección** en RAX.

En resumen: `LEA` hace matemáticas con direcciones sin acceder a la memoria. Se usa mucho para calcular punteros o hacer sumas rápidas (como `rax = rbx * 4 + 8`) sin tocar la RAM.


---

## 🛠️ Ejercicio Práctico: `instructions_demo.asm`

En este programa aplicaremos todo: sumas, restas, XOR y el potente `LEA`.

### Pasos para ejecutar:
1. **Compilar**:
   ```bash
   nasm -f elf64 instructions_demo.asm -o instructions_demo.o
   ld instructions_demo.o -o instructions_demo
   ```
2. **Analizar con GDB**:
   ```bash
   gdb ./instructions_demo
   (gdb) break _start
   (gdb) run
   (gdb) layout regs
   (gdb) stepi
   ```
   *Observa cómo cambian los registros en cada instrucción aritmética y lógica.*

---

## 🏆 Desafíos del Módulo
Pon a prueba lo aprendido:
1. **Máscara de Bits**: Crea un valor en `RAX` y usa la instrucción `AND` para "limpiar" todos los bits excepto los últimos 4 (máscara `0x0F`). Guarda el resultado en `RBX`.
2. **Matemáticas con LEA**: Intenta calcular la expresión `(RAX * 4) + (RBX * 2) + 100` usando la menor cantidad de instrucciones `LEA` posible.

