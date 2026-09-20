# 📚 Módulo 2: Los Registros (Registers)

Si la RAM es un almacén gigante y lejano, los **Registros** son la mesa de trabajo del procesador. Son espacios de almacenamiento ultra-rápidos situados dentro de la CPU. 

En x86_64, la mayoría de los registros son de **64 bits**.

## 1. Los Registros de Propósito General (GPRs)

Estos son los que usarás el 90% del tiempo. Se llaman "de propósito general" porque puedes usarlos para casi cualquier cosa (sumas, guardar direcciones, contadores).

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

Tomemos el **RAX** como ejemplo:
- **RAX**: El registro completo (64 bits).
- **EAX**: Los 32 bits inferiores de RAX.
- **AX**: Los 16 bits inferiores de RAX.
- **AH / AL**: Los 8 bits superiores e inferiores de AX, respectivamente.

**Regla de oro:** Si escribes en un registro de 32 bits (como `EAX`), los 32 bits superiores de `RAX` se ponen a cero automáticamente.

## 3. El Registro de Flags (RFLAGS)

Hay un registro especial que no puedes usar para guardar números, sino que guarda el **estado** de la CPU. Se llama `RFLAGS`. 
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
