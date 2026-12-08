#include <stdio.h>

int es_espacio(int c) {
    return (c == ' ' || c == '\t' || c == '\n' || c == '\r' || c == '\v');
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Error: Faltan argumentos.\n");
        return -1;
    }

    FILE *archivo = fopen(argv[1], "r");
    if (archivo == NULL) {
        printf("Error: No se pudo abrir el archivo\n");
        return -1;
    }

    int lineas = 0;
    int palabras = 0;
    int caracteres = 0;
    int en_palabra = 0; // Bandera para saber si estamos dentro de una palabra
    int c;

    while ((c = fgetc(archivo)) != EOF) {
        caracteres++;

        // Conteo de líneas
        if (c == '\n') {
            lineas++;
        }

        // Conteo palabras
        if (es_espacio(c)) {
            en_palabra = 0;
        } else if (en_palabra == 0) {
            en_palabra = 1; // Encontramos inicio de nueva palabra
            palabras++;
        }
    }

    if (archivo != NULL) {
        fclose(archivo);
    }

    printf("%d %d %d %s\n", lineas, palabras, caracteres, argv[1]);
    return 0;
}
