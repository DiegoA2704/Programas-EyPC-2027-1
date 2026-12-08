#include <stdio.h>

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Faltan argumentos.\n");
        return -1;
    }

    FILE *archivo = fopen(argv[1], "r");
    if (archivo == NULL) {
        printf("No se pudo abrir el archivo %s\n", argv[1]);
        return -1;
    }

    char c;
    while ((c = fgetc(archivo)) != EOF) {
        putchar(c);
    }

    fclose(archivo);
    return 0;
}
