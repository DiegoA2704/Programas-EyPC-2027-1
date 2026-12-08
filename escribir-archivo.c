#include <stdio.h>

int main(int argc, char *argv[]) {
    char *nombre = "Adrian";
    FILE *archivo;

    if (argc < 2) {
        printf("Error fatal: faltan argumentos\n");
        return -1;
    }

    archivo = fopen(argv[1], "w");
    if (archivo == NULL) {
        printf("Error: No se pudo abrir el archivo %s\n", argv[1]);
        return -1;
    }

    for (int i = 0; i < 6; i++) {
        putc(nombre[i], archivo);
    }

    if (archivo != NULL) {
        fclose(archivo);
    }
    return 0;
}
