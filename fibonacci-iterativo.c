#include <stdio.h>

void fibbonacci(int n) {
    if (n <= 0) {
        return;
    }
    int a = 0;
    int b = 1;
    int temp;
    for (int i = 0; i < n; i++) {
        printf("%d\n", a);
        temp = a + b;
        a = b;
        b = temp;
    }
}
