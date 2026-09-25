# 📚 Módulo 00: Fundamentos de Computación y Representación de Datos

Antes de escribir una sola línea de Assembly, es crucial entender cómo la CPU "ve" la información. El procesador no entiende de números decimales, letras o colores; solo entiende de **niveles de voltaje** (alto/bajo), que representamos como **bits (0 y 1)**.

## 1. Sistemas Numéricos

### Binario (Base 2)
Es el lenguaje natural del hardware. Cada dígito es un **bit**. 
- `0` = Apagado / Bajo voltaje
- `1` = Encendido / Alto voltaje

### Hexadecimal (Base 16)
El binario es ilegible para los humanos (`101101101010...`). El hexadecimal simplifica esto agrupando cada 4 bits en un solo carácter.
- **0-9** se mantienen igual.
- **A=10, B=11, C=12, D=13, E=14, F=15**.
- *Ejemplo:* `1111` en binario es `F` en hexadecimal. `1010` es `A`.

### ¿Por qué usar Hexadecimal en Assembly?
Porque hay una correspondencia directa: **2 dígitos hexadecimales = 1 byte (8 bits)**.
Si ves `0xFF`, sabes que es `1111 1111` en binario.

---

## 2. Representación de Números Enteros

### Números Sin Signo (Unsigned)
Simplemente convierten el binario a decimal. Un registro de 64 bits puede guardar valores desde $0$ hasta $2^{64}-1$.

### Números con Signo: El Complemento a Dos (Two's Complement)
¿Cómo representa la CPU los números negativos? No usa un signo "menos" ($\text{-}$), sino que utiliza el **bit más significativo (MSB)** como indicador de signo:
- **0**: Positivo
- **1**: Negativo

Para obtener el negativo de un número en Complemento a Dos:
1. Invierte todos los bits (0 $\rightarrow$ 1, 1 $\rightarrow$ 0).
2. Suma 1 al resultado.

*Ejemplo con 8 bits:* 
Número $5$: `0000 0101`
Invertido: `1111 1010`
$+ 1$: `1111 1011` $\rightarrow$ Este es el $-5$.

---

## 3. Endianness (El Orden de los Bytes)

Cuando un dato (como un entero de 64 bits) es demasiado grande para caber en un solo byte de memoria, la CPU debe decidir en qué orden guardar los bytes.

### Little-Endian (x86_64)
La arquitectura Intel/AMD usa **Little-Endian**. Esto significa que el **byte menos significativo (LSB)** se guarda en la dirección de memoria más baja.
*Ejemplo:* El valor `0x12345678` se guarda en memoria así:
`[Dirección 0]: 0x78`
`[Dirección 1]: 0x56`
`[Dirección 2]: 0x34`
`[Dirección 3]: 0x12`

### Big-Endian
El byte más significativo se guarda primero. Es común en protocolos de red (TCP/IP) y algunas arquitecturas antiguas.

---

## 🛠️ Resumen Rápido para el Programador
- **1 Byte** = 8 bits = 2 dígitos Hex.
- **1 Word** (x86) = 2 bytes.
- **1 Double Word** = 4 bytes.
- **1 Quad Word** = 8 bytes (estándar en x86_64).
- **Endianness**: Recuerda que en GDB, los bytes de un número aparecerán "al revés" en la memoria.
