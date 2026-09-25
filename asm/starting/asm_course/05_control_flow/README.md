# 📚 Módulo 5: Control de Flujo (La Lógica)

Hasta ahora, nuestros programas han sido lineales: la CPU ejecuta la instrucción 1, luego la 2, luego la 3... Hasta el final. Pero la programación real requiere tomar decisiones.

En Assembly, no existen los `if`, `while` o `for`. Todo se hace mediante **Comparaciones** y **Saltos (Jumps)**.

## 1. El proceso de decisión

### 🔍 Deep Dive: El Pipeline y la Predicción de Saltos
En la CPU, las instrucciones no se ejecutan una a una, sino que pasan por una "línea de ensamblaje" llamada **Pipeline**. Mientras una instrucción se ejecuta, la siguiente ya se está decodificando.

Cuando la CPU encuentra un salto (`JE`, `JG`, etc.), tiene un problema: no sabe qué instrucción cargar a continuación hasta que la comparación termine. Para no detenerse, la CPU usa un **Predictor de Saltos (Branch Predictor)** que intenta adivinar si el salto ocurrirá o no. Si adivina mal, debe vaciar todo el pipeline y empezar de nuevo, lo que provoca una pequeña penalización de rendimiento.

Para tomar una decisión, la CPU sigue siempre este patrón de dos pasos:
1. **Comparar**: Se comparan dos valores. Esta operación no cambia los registros, pero **activa o desactiva banderas (flags)** en el registro `RFLAGS`.
2. **Saltar**: Se usa una instrucción de salto que mira una bandera específica y decide si saltar a otra parte del código o seguir adelante.


### La instrucción `CMP` (Compare)
`cmp rax, rbx` básicamente hace una resta (`rax - rbx`) pero **no guarda el resultado**, solo actualiza las banderas:
- Si `rax == rbx` $\rightarrow$ Se activa el **Zero Flag (ZF)**.
- Si `rax < rbx` $\rightarrow$ Se activa el **Sign Flag (SF)**.

## 2. Tipos de Saltos (Jumps)

### 🔍 Deep Dive: Saltos con Signo vs Sin Signo
Este es uno de los errores más comunes en Assembly. Dependiendo de si tus números son positivos/negativos o simplemente bytes sin signo, debes usar saltos diferentes:
- **Saltos con Signo (`JG`, `JL`, `JGE`, `JLE`)**: Usan la bandera de signo (`SF`) y la de overflow (`OF`). Se usan cuando trabajas con números que pueden ser negativos.
- **Saltos sin Signo (`JA`, `JB`, `JAE`, `JBE`)**: Usan la bandera de acarreo (`CF`). "A" viene de *Above* (por encima) y "B" de *Below* (por debajo). Se usan para direcciones de memoria o contadores que nunca son negativos.

### Saltos Incondicionales
- `jmp etiqueta`: Salta a la etiqueta sin preguntar nada. Es el `goto` de Assembly.


### Saltos Condicionales (Los más importantes)
Estos saltos solo ocurren si se cumple una condición en los flags:

| Instrucción | Significado | Condición (en lenguaje humano) |
| :--- | :--- | :--- |
| **JE** | Jump if Equal | Saltar si son iguales (ZF=1) |
| **JNE** | Jump if Not Equal | Saltar si son diferentes (ZF=0) |
| **JG** | Jump if Greater | Saltar si el primero es mayor (con signo) |
| **JL** | Jump if Less | Saltar si el primero es menor (con signo) |
| **JGE** | Jump if Greater or Equal | Saltar si es mayor o igual |
| **JLE** | Jump if Less or Equal | Saltar si es menor o igual |

## 3. Construyendo Estructuras Lógicas

### El `IF / ELSE`
```nasm
    cmp rax, rbx
    je  es_igual       ; Si son iguales, salta a 'es_igual'
    ; --- Código del ELSE ---
    ; (Aquí va lo que pasa si NO son iguales)
    jmp fin            ; Saltamos al final para no ejecutar el bloque 'es_igual'

es_igual:
    ; --- Código del IF ---
    ; (Aquí va lo que pasa si son iguales)

fin:
```

### El `LOOP` (Bucle)
El salto más común para bucles es usar `RCX` como contador y saltar hacia atrás.

---

## 🛠️ Ejercicio Práctico: `flow_demo.asm`

En este programa implementaremos una lógica simple:
1. Compararemos dos números.
2. Si son iguales, pondremos un valor en `RAX`.
3. Si son diferentes, pondremos otro valor.
4. Haremos un bucle que reste 1 a un registro hasta llegar a cero.

### Pasos para ejecutar:
1. **Compilar**:
   ```bash
   nasm -f elf64 flow_demo.asm -o flow_demo.o
   ld flow_demo.o -o flow_demo
   ```
2. **Analizar con GDB**:
   ```bash
   gdb ./flow_demo
   (gdb) break _start
   (gdb) run
   (gdb) layout regs
   (gdb) stepi
   ```
   *Observa cómo el RIP "salta" hacia adelante o hacia atrás en el código.*

---

## 🏆 Desafíos del Módulo
Pon a prueba lo aprendido:
1. **El Mayor de Tres**: Crea un programa que compare tres registros (`RAX`, `RBX`, `RCX`) y mueva el valor más grande al registro `RDX`.
2. **Cuenta Regresiva**: Implementa un bucle que cuente desde 10 hasta 1, pero utiliza un salto condicional para omitir todos los números pares.

