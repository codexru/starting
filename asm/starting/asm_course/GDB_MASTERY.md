# 🛠️ GDB Mastery: Depurando Assembly

Depurar Assembly es muy diferente a depurar C o Python. No tienes variables con nombres claros; tienes registros y direcciones de memoria.

## 1. Comandos Esenciales de Navegación
- `break _start`: Pone un punto de parada al inicio.
- `run`: Inicia el programa.
- `stepi` (o `si`): Ejecuta **una sola instrucción** de máquina.
- `nexti` (o `ni`): Ejecuta la siguiente instrucción, pero **salta** las llamadas a funciones (no entra en el `CALL`).
- `continue`: Sigue ejecutando hasta el siguiente breakpoint.

## 2. Visualización de Estado
- `layout regs`: **FUNDAMENTAL**. Divide la pantalla para mostrar los registros en tiempo real arriba y el código abajo.
- `info registers`: Lista los valores actuales de todos los registros.
- `p $rax`: Imprime el valor actual del registro RAX en decimal.
- `p/x $rax`: Imprime el valor del registro RAX en hexadecimal.

## 3. Inspección de Memoria (`x` - Examine)
La instrucción `x` es la herramienta más potente para ver la RAM.
Sintaxis: `x / [n][formato][tamaño] [dirección]`

| Formato | Significado | Tamaño | Significado |
| :--- | :--- | :--- | :--- |
| `x` | Hexadecimal | `b` | Byte (1 byte) |
| `d` | Decimal | `h` | Halfword (2 bytes) |
| `u` | Unsigned Dec | `w` | Word (4 bytes) |
| `s` | String | `g` | Giant (8 bytes) |

**Ejemplos comunes**:
- `x/gx $rsp`: Mira el valor actual en el tope del stack (8 bytes en Hex).
- `x/10gx $rsp`: Mira los siguientes 10 valores del stack (ideal para ver frames).
- `x/s $rsi`: Mira el contenido de la dirección en RSI como una cadena de texto.
- `x/16xb &buffer`: Mira los primeros 16 bytes del buffer en formato hexadecimal.

## 4. Trucos Avanzados
- `watch *0xADDRESS`: Detiene el programa automáticamente cuando el valor en esa dirección de memoria cambia.
- `disassemble main`: Muestra el código ensamblado de la función `main`.
- `set $rax = 10`: Cambia el valor de un registro en tiempo real para probar diferentes caminos lógicos.
