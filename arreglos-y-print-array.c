#include <stdio.h>

void f(int a[], int tam) {
    int b[tam];
}

void print_array(int a[], int n) {
    for (int i = 0; i < n; i++) {
        printf("%d, ", a[i]);
    }
}

int main() {
    int arr[5];
    f(arr, 5);
    return 0;
}
