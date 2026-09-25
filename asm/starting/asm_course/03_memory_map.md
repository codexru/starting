# 🗺️ Mapa de Memoria de un Proceso en Linux

Cuando ejecutas un programa, el kernel de Linux no simplemente "suelta" el código en la RAM. Crea un **Espacio de Direcciones Virtuales**. Esto significa que tu programa cree que tiene toda la memoria para él solo, pero el hardware (MMU) traduce esas direcciones a direcciones físicas reales.

## 1. Estructura del Espacio de Direcciones

El mapa de memoria se organiza generalmente de la siguiente manera (de direcciones bajas a altas):

### 🟢 Segmento de Código (`.text`)
Aquí reside el código ejecutable. 
- **Permisos**: Lectura y Ejecución ($\text{R-X}$). No se puede escribir aquí (para evitar que el programa se modifique a sí mismo).
- **Contenido**: Las instrucciones de máquina que el procesador ejecuta.

### 🟡 Segmento de Datos (`.data`)
Aquí se guardan las variables globales e inicializadas.
- **Permisos**: Lectura y Escritura ($\text{RW-}$).
- **Contenido**: Constantes y variables que ya tienen un valor definido en el código fuente.

### ⚪ Segmento BSS (`.bss`)
Abreviatura de *Block Started by Symbol*. Aquí se reservan espacios para variables globales **no inicializadas**.
- **Permisos**: Lectura y Escritura ($\text{RW-}$).
- **Contenido**: Espacio vacío que el Kernel rellena con ceros al iniciar el programa. No ocupa espacio en el archivo ejecutable en disco, solo en la RAM.

### 🔵 El Heap (Montículo)
Espacio para memoria dinámica (la que pides con `malloc` en C o `brk` en syscalls).
- **Crecimiento**: Crece **hacia arriba** (hacia direcciones más altas).
- **Gestión**: El programador es responsable de liberar esta memoria.

### 🔴 El Stack (Pila)
Espacio para variables locales, argumentos de funciones y direcciones de retorno.
- **Crecimiento**: Crece **hacia abajo** (hacia direcciones más bajas).
- **Gestión**: Automática. Cuando haces `PUSH`, el `RSP` baja. Cuando haces `POP`, el `RSP` sube.

---

## 2. ¿Por qué el Stack y el Heap crecen en direcciones opuestas?

Esta es una decisión de diseño clásica. Al poner el Stack en el tope y el Heap en la base, ambos pueden crecer la máxima cantidad posible antes de chocar entre sí en el centro del espacio de direcciones. Esto maximiza la eficiencia del uso de la RAM virtual.

## 3. El Concepto de "Segment Fault" (Segmentation Fault)

Un **Segmentation Fault** ocurre cuando tu programa intenta acceder a una dirección de memoria que:
1. No le pertenece (está fuera de sus segmentos asignados).
2. Tiene permisos incorrectos (ej. intentar escribir en la sección `.text`).

El Kernel detecta esto mediante la MMU y envía una señal `SIGSEGV` al proceso, matándolo inmediatamente para proteger la estabilidad del sistema.

---

## 🛠️ Guía Visual para GDB
Cuando uses `info proc mappings` en GDB, verás exactamente estas secciones:
- **`r-xp`**: Código (`.text`)
- **`rw-p`**: Datos (`.data` / `.bss`)
- **`rw-p` (en direcciones altas)**: El Stack.
