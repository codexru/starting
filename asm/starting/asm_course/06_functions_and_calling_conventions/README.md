# 📚 Módulo 6: Funciones y Convenciones de Llamada

Hasta ahora hemos escrito todo el código dentro de `_start`. Pero en programas reales, el código se divide en **funciones**. 

En Assembly, una función no es más que una etiqueta (`label`) a la que saltamos, pero con una diferencia crucial: usamos `CALL` y `RET` en lugar de `JMP`.

## 1. CALL y RET (El corazón de las funciones)

### 🔍 Deep Dive: El Costo de una Llamada
Hacer una llamada a una función no es "gratis". Hay un costo operativo llamado **overhead**. Cada vez que haces un `CALL`, la CPU debe escribir en la memoria RAM (el stack) la dirección de retorno. Si tienes una función muy pequeña que se llama millones de veces, este proceso de escribir y leer la RAM puede ralentizar el programa. Es por eso que los compiladores usan una técnica llamada **Inlining**, donde reemplazan el `CALL` la función directamente en el código para ahorrar tiempo.

### `CALL etiqueta`
Cuando haces un `CALL`, la CPU hace dos cosas:
1. **Guarda el RIP actual** (la dirección de la siguiente instrucción) en el tope del **Stack**.
2. **Salta** a la etiqueta de la función.

### `RET` (Return)
Cuando la función termina, la instrucción `RET` hace lo contrario:
1. **Saca (POP)** la dirección que estaba guardada en el tope del Stack.
2. **Vuelve** a esa dirección para seguir ejecutando el programa.

**⚠️ ¡Peligro!**: Si haces un `PUSH` dentro de una función y olvidas hacer el `POP` antes del `RET`, la CPU intentará volver a una dirección errónea (porque el tope del stack ya no es la dirección de retorno) y tendrás un **Segmentation Fault**.


## 2. Convenciones de Llamada (Calling Conventions)

### 🔍 Deep Dive: ¿Por qué una ABI?
Imagina que escribes una función increíble para calcular raíces cuadradas y la publicas como una librería. Si tú decides que los argumentos van en `RBX` y `RCX`, pero otro programador espera que vayan en `RDI` y `RSI`, sus programas nunca podrán comunicarse.

La **ABI (Application Binary Interface)** es el "contrato" legal del software. Establece que todos los programadores de Linux x86_64 deben usar los mismos registros para pasar datos. Gracias a esto, puedes llamar a funciones escritas en C, Rust o Go desde Assembly, porque todos respetan el mismo contrato.

¿Cómo sabe una función qué valores debe procesar? No hay "parámetros" como en `sumar(a, b)`. Hay que ponerse de acuerdo sobre dónde poner los datos.

En Linux x86_64, la convención estándar es la **System V AMD64 ABI**. Los argumentos se pasan en este orden exacto de registros:

1. **RDI** (1er argumento)
2. **RSI** (2do argumento)
3. **RDX** (3er argumento)
4. **RCX** (4to argumento)
5. **R8** (5to argumento)
6. **R9** (6to argumento)

El resultado de la función siempre se devuelve en el registro **RAX**.


## 3. Preservación de Registros (Callees-saved)

### 🔍 Deep Dive: El Frame de la Función (Stack Frame)
Cuando una función es compleja, no basta con usar registros; necesita espacio para sus propias variables locales. Para esto, se crea un **Stack Frame**. 

Se usa el registro `RBP` (Base Pointer) como un ancla fija. Al principio de la función, guardamos el `RBP` anterior y ponemos el `RBP` actual en el tope del stack. Ahora, cualquier variable local puede accederse usando un desplazamiento desde `RBP` (ej. `[rbp - 8]`), sin importar cuánto se mueva el `RSP` debido a otros `PUSH` y `POP`.

Si una función necesita usar registros que el programa principal también está usando, debe guardarlos para no "romper" el programa.
Los registros **RBX, RSP, RBP y R12-R15** deben ser preservados. Si los usas, debes hacer `PUSH` al inicio y `POP` al final.


---

## 🛠️ Ejercicio Práctico: `functions_demo.asm`

Crearemos una función sencilla llamada `sumar` que reciba dos números y devuelva la suma.

### Pasos para ejecutar:
1. **Compilar**:
   ```bash
   nasm -f elf64 functions_demo.asm -o functions_demo.o
   ld functions_demo.o -o functions_demo
   ```
2. **Analizar con GDB**:
   ```bash
   gdb ./functions_demo
   (gdb) break _start
   (gdb) run
   (gdb) layout regs
   ```
   *Presta mucha atención al registro **RSP** cuando ocurre el `CALL` y el `RET`.*

---

## 🏆 Desafíos del Módulo
Pon a prueba lo aprendido:
1. **Factorial Recursivo**: Implementa una función que calcule el factorial de un número llamándose a sí misma. Esto te obligará a manejar el stack con precisión quirúrgica.
2. **Multi-Argumentos**: Crea una función que reciba 4 argumentos y devuelva la suma de los dos primeros menos la suma de los dos últimos.

