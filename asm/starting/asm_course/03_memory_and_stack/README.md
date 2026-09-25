# 📚 Módulo 3: Memoria y el Stack (La Pila)

Ya sabemos que los registros son rápidos, pero son muy pocos. Para manejar datos grandes (como una lista de nombres o un archivo), necesitamos la **Memoria RAM**.

## 1. Direccionamiento de Memoria
En Assembly, no accedemos a las variables por "nombre" (como en C), sino por **direcciones de memoria** (números hexadecimales).

### 🔍 Deep Dive: Punteros vs Valores
Es fundamental entender la diferencia entre la **dirección** y el **contenido**. En lenguajes como C, esto se conoce como "referencias" o "punteros". En Assembly, el procesador no hace distinciones automáticas; tú debes ser explícito sobre si quieres la dirección de la variable o el dato que vive dentro de ella.

### Los Corchetes `[]`
En NASM, los corchetes significan **"el contenido de la dirección"**:
- `mov rax, var` $\rightarrow$ Mueve la **dirección** de `var` al registro RAX.
- `mov rax, [var]` $\rightarrow$ Mueve el **valor** guardado en la dirección de `var` al registro RAX.


## 2. El Stack (La Pila)
El Stack es una región de la memoria RAM gestionada de forma **LIFO** (*Last In, First Out*): el último dato en entrar es el primero en salir.

### 🔍 Deep Dive: La Physicalidad del Stack
Imagina una pila de platos: solo puedes poner uno arriba o quitar el que está arriba. En la arquitectura x86_64, el stack es fascinante porque **crece hacia abajo** (hacia direcciones de memoria más bajas). Esto se diseñó así para que el Stack y el Heap (que crece hacia arriba) puedan compartir el espacio de memoria sin chocar prematuramente.

### Instrucciones Clave:
- `PUSH rax`: "Empuja" el valor de RAX hacia el tope de la pila. El puntero `RSP` (Stack Pointer) se mueve hacia abajo.
- `POP rax`: "Saca" el valor del tope de la pila y lo guarda en RAX. El puntero `RSP` sube.


### ¿Para qué sirve el Stack?
1. **Guardar estados**: Si necesitas usar RAX para algo pero no quieres perder el valor que ya tenía, haces `PUSH rax`, haces tus cálculos, y luego `POP rax` para recuperar el valor original.
2. **Llamadas a funciones**: El stack guarda la dirección de retorno para que la CPU sepa a dónde volver cuando una función termina.

## 3. Modos de Direccionamiento Avanzado
Para acceder a arrays o estructuras, usamos una fórmula:
`[Base + Índice * Escala + Desplazamiento]`

Ejemplo: `mov rax, [rbx + rcx * 4 + 8]`
- `rbx`: Dirección base del array.
- `rcx`: Índice del elemento.
- `4`: Tamaño de cada elemento (4 bytes para un entero).
- `8`: Un salto extra (offset).

### 🔍 Deep Dive: Alineación de Memoria y Endianness
Existen dos conceptos críticos al leer memoria:
1. **Alineación**: La CPU es más eficiente cuando accede a datos que empiezan en direcciones múltiplos de su tamaño (ej. un `uint64` debe empezar en una dirección divisible por 8). Si no está alineado, la CPU puede necesitar dos ciclos de lectura en lugar de uno.
2. **Endianness (Little-Endian)**: En x86_64, el byte menos significativo se guarda primero. Si guardas `0x12345678`, en memoria verás `78 56 34 12`. ¡No te asustes si GDB te muestra los bytes "al revés"!

---

## 🛠️ Ejercicio Práctico: `memory_demo.asm`
...
## 🛠️ Ejercicio Práctico: `memory_demo.asm`

Este programa demuestra cómo guardar datos en la RAM, cómo usar la pila para no perder valores y cómo leer un array básico.

### Cómo analizarlo:
1. **Compilar**:
   ```bash
   nasm -f elf64 memory_demo.asm -o memory_demo.o
   ld memory_demo.o -o memory_demo
   ```
2. **GDB**:
   ```bash
   gdb ./memory_demo
   (gdb) break _start
   (gdb) run
   (gdb) layout regs
   ```
   *Presta atención a cómo el registro **RSP** cambia su valor cada vez que haces un PUSH o un POP.*

---

## 🏆 Desafíos del Módulo
Pon a prueba lo aprendido:
1. **Reversión de Stack**: Empuja tres valores diferentes a la pila y sácalos en tres registros distintos. Observa cómo el orden de salida es el inverso al de entrada (LIFO).
2. **Suma de Array**: Modifica `memory_demo.asm` para crear un array de 5 enteros y escribe un pequeño bucle que sume todos los elementos utilizando la fórmula `[Base + Índice * Escala]`.

