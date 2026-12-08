#include <stdio.h>
#include <stdbool.h>

bool es_primo(int n);

void indicar_primos(int arr[], int n) {
    for (int i = 0; i < n; i++) {
        if (es_primo(arr[i])) {
            printf("El número %d es primo\n", arr[i]);
        } else {
            printf("El número %d NO es primo\n", arr[i]);
        }
    }
}
