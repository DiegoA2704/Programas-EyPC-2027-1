#include <stdio.h>

int main(int argc, char **argv) {
    FILE *file;
    char c;
    int lines = 0, words = 0, chars = 0;

    if (argc < 2) {
        fputs("Error: Faltan argumentos\n", stderr);
        return -1;
    }

    file = fopen(argv[1], "r");
    if (!file) {
        perror("No se pudo abrir el archivo");
        return -1;
    }

    c = fgetc(file);
    while (!feof(file)) {
        switch (c) {
            case '\n':
                lines++;
                chars++;
                words++;
                break;
            case ' ':
            case '\t':
                words++;
                chars++;
                break;
            default:
                chars++;
        }
        c = fgetc(file);
    }

    if (file) fclose(file);
    return 0;
}
