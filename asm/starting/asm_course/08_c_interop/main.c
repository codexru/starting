#include <stdio.h>
#include <stdint.h>

// Declaramos la función externa escrita en Assembly
extern int64_t sum_array(int64_t *array, uint64_t n);

int main() {
    int64_t my_numbers[] = {10, 20, 30, 40, 50};
    uint64_t length = 5;

    printf("Calculando la suma del array desde Assembly...\n");
    int64_t total = sum_array(my_numbers, length);

    printf("La suma total es: %ld\n", total);
    printf("Resultado esperado: 150\n");

    return 0;
}
