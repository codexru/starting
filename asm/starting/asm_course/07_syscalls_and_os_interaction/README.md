# 📚 Módulo 7: Syscalls e Interacción con el SO

Has llegado al último módulo. Hasta ahora hemos movido datos dentro de la CPU y la RAM, pero para que un programa sea útil, debe interactuar con el mundo exterior: imprimir texto, leer el teclado, crear archivos o cerrar el proceso.

En Linux, el software de usuario (User Space) no tiene permiso para acceder directamente al hardware (disco duro, monitor, etc.). Para hacerlo, debe pedirle permiso al **Kernel** (el corazón del SO) mediante una **Syscall (System Call)**.

## 1. ¿Cómo funciona una Syscall?

### 🔍 Deep Dive: User Mode vs Kernel Mode
¿Por qué no podemos simplemente escribir en el monitor directamente? Por seguridad. La CPU tiene niveles de privilegio llamados **Rings** (Anillos).
- **Ring 3 (User Mode)**: Donde corren tus programas. No tienen permiso para tocar el hardware.
- **Ring 0 (Kernel Mode)**: Donde corre el núcleo del SO. Tiene control total.

La instrucción `syscall` es la única "puerta segura" que permite a un programa saltar del Ring 3 al Ring 0. El Kernel recibe la petición, verifica que sea legal, la ejecuta y te devuelve el control. Sin este mecanismo, cualquier programa malicioso podría borrar tu disco duro en un milisegundo.

Una syscall es como un "formulario de solicitud" que le envías al Kernel:
1. Pones el **Número de la Syscall** en `RAX` (para decirle al Kernel QUÉ quieres hacer).
2. Pones los **Argumentos** en los registros según la ABI (`RDI`, `RSI`, `RDX`, etc.).
3. Ejecutas la instrucción `syscall`.
4. La CPU detiene tu programa, el Kernel hace el trabajo, pone el resultado en `RAX` y devuelve el control a tu programa.


## 2. Las Syscalls más comunes en x86_64

### 🔍 Deep Dive: La Abstracción del "Todo es un Archivo"
En Linux, casi todo se trata como si fuera un archivo: el teclado, la pantalla, un socket de internet o un disco duro. Por eso usamos los mismos `fd` (File Descriptors) y syscalls (`read`/`write`) para interactuar con cosas tan diferentes. Esto simplifica enormemente la programación, ya que no necesitas un código diferente para escribir en un archivo que para escribir en la terminal.

Aquí tienes la tabla de las herramientas básicas para sobrevivir en Linux:

| Syscall | RAX | Argumentos | Descripción |
| :--- | :--- | :--- | :--- |
| **sys_read** | 0 | RDI (fd), RSI (buf), RDX (len) | Lee datos del teclado/archivo. |
| **sys_write** | 1 | RDI (fd), RSI (buf), RDX (len) | Escribe datos en pantalla/archivo. |
| **sys_open** | 2 | RDI (path), RSI (flags), RDX (mode) | Abre un archivo. |
| **sys_close** | 3 | RDI (fd) | Cierra un archivo. |
| **sys_exit** | 60 | RDI (error_code) | Finaliza el programa. |

### ¿Qué es el File Descriptor (fd)?
El `fd` es un número que identifica el canal de comunicación:
- `0`: **stdin** (entrada estándar / teclado).
- `1`: **stdout** (salida estándar / pantalla).
- `2`: **stderr** (errores / pantalla).


## 3. Ejemplo: Leer del teclado y repetir

Para hacer un "eco" de lo que el usuario escribe, el flujo es:
`sys_read (teclado) $\rightarrow$ Buffer en RAM $\rightarrow$ sys_write (pantalla)`.

---

## 🛠️ Ejercicio Final: `syscall_demo.asm`

En este programa implementaremos un "mini-eco". El programa esperará a que escribas algo, lo guardará en la memoria y luego lo imprimirá de vuelta.

### Pasos para ejecutar:
1. **Compilar**:
   ```bash
   nasm -f elf64 syscall_demo.asm -o syscall_demo.o
   ld syscall_demo.o -o syscall_demo
   ```
2. **Ejecutar**:
   ```bash
   ./syscall_demo
   ```
   *(Escribe algo y presiona Enter)*.

3. **Analizar con GDB**:
   - Pon un breakpoint en la syscall de lectura.
   - Escribe algo en el programa.
   - Mira el contenido del `buffer` en la memoria para ver cómo se guardaron tus letras.

---

## 🏆 Desafíos del Módulo
Pon a prueba lo aprendido:
1. **Contador de Caracteres**: Modifica `syscall_demo.asm` para que, después de leer la entrada del usuario, calcule cuántos caracteres fueron escritos e imprima ese número en la pantalla.
2. **Creador de Archivos**: Usa `sys_open` (con banderas de creación) y `sys_write` para crear un archivo llamado `output.txt` y escribir en él la frase "Hola desde Assembly!".

