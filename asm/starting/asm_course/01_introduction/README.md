# 📚 Módulo 1: Introducción a Assembly x86_64

Bienvenido al primer paso. Aquí entenderás qué está pasando realmente cuando escribes código y cómo convertir ese texto en algo que la CPU pueda ejecutar.

## 1. ¿Qué es Assembly?
El ensamblador no es un lenguaje de "alto nivel" como Python. Es una traducción directa a las instrucciones del procesador. 

### 🔍 Deep Dive: El Abismo Hardware-Software
La CPU no entiende de palabras como `mov` o `add`. Lo que realmente ocurre es que cada instrucción corresponde a un **opcode** (un patrón de bits específico). El Assembly es simplemente una capa humana para no tener que escribir ceros y unos. 

Toda operación en un lenguaje de alto nivel (como un `print()` en Python) se descompone internamente en una serie de instrucciones de Assembly y llamadas al sistema (syscalls) exactamente como las que verás en este curso.

**Flujo de trabajo en Linux:**
`Código Fuente (.asm)` $\xrightarrow{NASM}$ `Código Objeto (.o)` $\xrightarrow{LD (Linker)}$ `Ejecutable`

- **NASM**: Traduce tus instrucciones (ej. `mov`) a bytes (opcodes).
- **LD**: Organiza esos bytes, resuelve direcciones de memoria y crea el formato final que Linux entiende (ELF).

### 🛠️ El Rol del Linker y el Formato ELF
Cuando usas `ld`, no solo estás uniendo archivos. Estás creando un archivo en formato **ELF (Executable and Linkable Format)**. Este formato incluye una cabecera que le dice al Kernel de Linux exactamente en qué dirección de memoria debe cargar el código y dónde se encuentra la etiqueta `_start`. Sin el linker, el sistema operativo no sabría por dónde empezar a ejecutar tu programa.


## 2. Anatomía de un archivo .asm
Un programa de Assembly se divide normalmente en **Secciones**:

- `section .text`: Aquí va el código real (las instrucciones). Siempre debe empezar con una etiqueta global (como `global _start`) para que el linker sepa dónde empieza el programa.
- `section .data`: Aquí definimos constantes y variables inicializadas (ej. el texto de un mensaje).
- `section .bss`: Aquí reservamos espacio para variables que no tienen un valor inicial.

## 3. Tu primera herramienta: `sys_write`
En Assembly no existe `print()`. Para mostrar algo en pantalla, tenemos que pedirle permiso al Kernel de Linux mediante una **Syscall** (Llamada al Sistema).
Para imprimir, usamos la syscall número **1** (`sys_write`).

---

## 🛠️ Ejercicio Práctico: Hola Mundo

En la carpeta encontrarás el archivo `hello.asm`. 

### Pasos para ejecutarlo:

1. **Ensamblar**:
   ```bash
   nasm -f elf64 hello.asm -o hello.o
   ```
   *-f elf64 le dice a NASM que queremos un ejecutable de 64 bits para Linux.*

2. **Enlazar**:
   ```bash
   ld hello.o -o hello
   ```

3. **Ejecutar**:
   ```bash
   ./hello
   ```

## 🔍 Análisis con GDB (El superpoder)
Para ver los registros cambiar en tiempo real:
```bash
gdb ./hello
(gdb) break _start    # Pone un punto de parada al inicio
(gdb) run             # Inicia el programa
(gdb) layout regs     # MUESTRA LOS REGISTROS EN PANTALLA
(gdb) stepi           # Ejecuta la instrucción actual y pasa a la siguiente
```

---

## 🏆 Desafíos del Módulo
Pon a prueba lo aprendido:
1. **Mensaje Personalizado**: Modifica `hello.asm` para imprimir tu nombre y una frase corta. Luego, ejecuta `readelf -S hello` en tu terminal y observa el tamaño de las secciones `.text` y `.data`.
2. **La Prueba del Crash**: Elimina la syscall `sys_exit` de `hello.asm`, ensámblalo y ejecútalo. Usa GDB para observar por qué el programa falla con un "Segmentation Fault" y qué estaba intentando ejecutar la CPU después del `sys_write`.

