# 🔌 Módulo 08: Interoperabilidad con C (Interop)

En el mundo real, rara vez escribimos un programa entero en Assembly. Lo más común es escribir el núcleo crítico de una aplicación en C o C++, y optimizar solo las funciones más lentas escribiéndolas en Assembly.

## 1. La ABI como Puente
Para que un programa en C pueda llamar a una función en Assembly, ambos deben hablar el mismo idioma. Esto es lo que llamamos la **ABI (Application Binary Interface)**.

En Linux x86_64, tanto C como Assembly siguen la **System V AMD64 ABI**:
- Los argumentos se pasan en `RDI`, `RSI`, `RDX`, `RCX`, `R8`, `R9`.
- El valor de retorno se pone en `RAX`.

## 2. El Flujo de Trabajo de Interoperabilidad

1. **Escribir la función en Assembly**: Debe ser declarada como `global` para que el linker de C la encuentre.
2. **Escribir el wrapper en C**: Se declara la función como `extern` para indicarle al compilador que la implementación está en otro archivo.
3. **Enlazar**: El compilador de C (`gcc`) se encarga de unir el objeto de C con el objeto de Assembly.

---

## 🛠️ Ejercicio Práctico: `interop_demo`

En este ejemplo, crearemos una función en Assembly que suma todos los elementos de un array y la llamaremos desde un programa en C.

### Pasos para compilar y ejecutar:

1. **Ensamblar la función de ASM**:
   ```bash
   nasm -f elf64 interop_demo.asm -o interop_demo.o
   ```

2. **Compilar C y Enlazar**:
   ```bash
   gcc main.c interop_demo.o -o interop_demo
   ```

3. **Ejecutar**:
   ```bash
   ./interop_demo
   ```
