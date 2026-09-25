# 📚 Módulo 2: Los Registros (Registers)

Si la RAM es un almacén gigante y lejano, los **Registros** son la mesa de trabajo del procesador. Son espacios de almacenamiento ultra-rápidos situados dentro de la CPU. 

En x86_64, la mayoría de los registros son de **64 bits**.

## 1. Los Registros de Propósito General (GPRs)
Si la RAM es un almacén gigante y lejano, los **Registros** son la mesa de trabajo del procesador. Son espacios de almacenamiento ultra-rápidos situados dentro de la CPU. 

### 🔍 Deep Dive: El Muro de la Memoria (Memory Wall)
¿Por qué necesitamos registros si ya tenemos RAM? Por la **latencia**. Acceder a un registro toma menos de 1 nanosegundo, mientras que acceder a la RAM puede tomar ~100 nanosegundos. La CPU no puede permitirse esperar a la RAM para cada suma o comparación; los registros existen para mantener los datos "a mano" mientras se procesan.

En x86_64, la mayoría de los registros son de **64 bits**.

### Los "Big 8" (64 bits):
| Registro | Nombre Original | Uso Principal (Convención) |
| :--- | :--- | :--- |
| **RAX** | Accumulator | Resultados de operaciones y valor de retorno de funciones. |
| **RBX** | Base | Puntero a datos en la memoria. |
| **RCX** | Counter | Usado automáticamente en bucles (loops). |
| **RDX** | Data | Operaciones de E/S y extensiones de RAX en multiplicaciones. |
| **RSI** | Source Index | Puntero al origen de datos (usado mucho en `sys_write`). |
| **RDI** | Destination Index | Puntero al destino de datos (usado mucho en `sys_read`). |
| **RBP** | Base Pointer | Marca el inicio del "frame" de una función en el stack. |
| **RSP** | Stack Pointer | Apunta siempre al tope actual de la pila (stack). |


## 2. El Concepto de "Sub-Registros" (Herencia)

Una de las cosas más confusas al principio es que puedes acceder a partes de un registro de 64 bits. Esto es así por compatibilidad con versiones antiguas (32, 16 y 8 bits).

### 🔍 Deep Dive: Compatibilidad y Evolución
El hecho de que tengamos `RAX` $\rightarrow$ `EAX` $\rightarrow$ `AX` $\rightarrow$ `AL` es el resultado de décadas de evolución. La arquitectura x86 evolucionó de 16 a 32 y finalmente a 64 bits. Para que el software antiguo siguiera funcionando, los ingenieros diseñaron los nuevos registros como extensiones de los anteriores, permitiendo que la CPU maneje datos de diferentes tamaños sin cambiar la arquitectura base.

Tomemos el **RAX** como ejemplo:
- **RAX**: El registro completo (64 bits).
- **EAX**: Los 32 bits inferiores de RAX.
- **AX**: Los 16 bits inferiores de RAX.
- **AH / AL**: Los 8 bits superiores e inferiores de AX, respectivamente.

**Regla de oro:** Si escribes en un registro de 32 bits (como `EAX`), los 32 bits superiores de `RAX` se ponen a cero automáticamente.


## 3. El Registro de Flags (RFLAGS)

Hay un registro especial que no puedes usar para guardar números, sino que guarda el **estado** de la CPU. Se llama `RFLAGS`. 

### 🔍 Deep Dive: ¿Cómo "piensa" la CPU?
Cuando ejecutas una instrucción como `CMP rax, rbx`, la CPU no hace una comparación lógica abstracta. En realidad, realiza una **resta** (`RAX - RBX`). No guarda el resultado de la resta, pero observa qué sucedió:
- ¿El resultado fue 0? $\rightarrow$ Se activa el **Zero Flag (ZF)**.
- ¿El resultado fue negativo? $\rightarrow$ Se activa el **Sign Flag (SF)**.
- ¿Hubo un acarreo? $\rightarrow$ Se activa el **Carry Flag (CF)**.

Luego, las instrucciones de salto (como `JE` o `JG`) simplemente miran estas banderas para decidir si saltan o no.

Contiene "banderas" (flags) que se activan o desactivan según el resultado de una instrucción:
- **ZF (Zero Flag)**: Se activa si el resultado de una operación fue 0.
- **SF (Sign Flag)**: Se activa si el resultado fue negativo.
- **CF (Carry Flag)**: Se activa si hubo un acarreo en una operación aritmética.

Esto es lo que permite que el procesador "tome decisiones" (estudiaremos esto a fondo en el Módulo 5).


---

## 🛠️ Ejercicio Práctico: `registers_demo.asm`

En este ejemplo no imprimiremos nada en pantalla (porque eso requiere syscalls), sino que manipularemos registros. El objetivo es que uses **GDB** para ver cómo cambian los valores.

### Cómo ejecutar y analizar:
1. **Compilar**:
   ```bash
   nasm -f elf64 registers_demo.asm -o registers_demo.o
   ld registers_demo.o -o registers_demo
   ```
2. **Analizar con GDB**:
   ```bash
   gdb ./registers_demo
   (gdb) break _start
   (gdb) run
   (gdb) layout regs
   (gdb) stepi
   ```
   *Observa cómo RAX, RBX y RCX cambiante sus valores en cada paso.*

---

## 🏆 Desafíos del Módulo
Pon a prueba lo aprendido:
1. **El Juego de las Máscaras**: Usa la instrucción `AND` para aislar los últimos 4 bits de un número almacenado en `RAX` (usando la máscara `0x0F`) y guarda el resultado en `RBX`.
2. **Intercambio de Registros**: Implementa una lógica para intercambiar los valores de `RAX` y `RBX` sin usar un tercer registro temporal (Pista: investiga el algoritmo de intercambio XOR).

