# ⚡ Assembly x86_64 Cheat Sheet (Referencia Rápida)

Esta es una guía condensada para programadores de Assembly en Linux.

## 1. Registros Principales (GPRs)
| Registro | Tamaño | Uso Convencional |
| :--- | :--- | :--- |
| **RAX** | 64-bit | Acumulador / Valor de retorno |
| **RBX** | 64-bit | Base / Callee-saved |
| **RCX** | 64-bit | Contador (Loops) |
| **RDX** | 64-bit | Datos / Divisiones |
| **RSI** | 64-bit | Source Index (Argumento 2) |
| **RDI** | 64-bit | Destination Index (Argumento 1) |
| **RBP** | 64-bit | Base Pointer (Ancla del frame) |
| **RSP** | 64-bit | Stack Pointer (Tope de la pila) |

## 2. Convención de Llamadas (System V ABI)
Orden de paso de argumentos para funciones:
`RDI` $\rightarrow$ `RSI` $\rightarrow$ `RDX` $\rightarrow$ `RCX` $\rightarrow$ `R8` $\rightarrow$ `R9`
**Retorno**: Siempre en `RAX`.

## 3. Syscalls Comunes (Linux x86_64)
| Función | RAX | Arg 1 (RDI) | Arg 2 (RSI) | Arg 3 (RDX) |
| :--- | :--- | :--- | :--- | :--- |
| `sys_read` | 0 | fd | buffer | length |
| `sys_write` | 1 | fd | buffer | length |
| `sys_open` | 2 | path | flags | mode |
| `sys_close` | 3 | fd | - | - |
| `sys_exit` | 60 | error_code | - | - |

**File Descriptors**: `0` (stdin), `1` (stdout), `2` (stderr).

## 4. Saltos Condicionales (Jumps)
| Mnemónico | Significado | Tipo | Flag Clave |
| :--- | :--- | :--- | :--- |
| **JE** | Jump if Equal | Ambas | ZF = 1 |
| **JNE** | Jump if Not Equal | Ambas | ZF = 0 |
| **JG** | Jump if Greater | Signed | SF == OF |
| **JL** | Jump if Less | Signed | SF != OF |
| **JA** | Jump if Above | Unsigned | CF = 0 |
| **JB** | Jump if Below | Unsigned | CF = 1 |
