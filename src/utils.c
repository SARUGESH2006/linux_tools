#include <stdio.h>
#include <stdlib.h>
#include "utils.h"

void display_file(const char *filename)
{
    FILE *fp;
    char ch;

    fp = fopen(filename, "r");

    if (fp == NULL)
    {
        printf("Cannot open file\n");
        return;
    }

    while ((ch = fgetc(fp)) != EOF)
    {
        putchar(ch);
    }

    fclose(fp);
}

void copy_file(const char *src, const char *dest)
{
    FILE *fs, *fd;
    char ch;

    fs = fopen(src, "r");

    if (fs == NULL)
    {
        printf("Source file not found\n");
        return;
    }

    fd = fopen(dest, "w");

    if (fd == NULL)
    {
        printf("Destination file error\n");
        fclose(fs);
        return;
    }

    while ((ch = fgetc(fs)) != EOF)
    {
        fputc(ch, fd);
    }

    fclose(fs);
    fclose(fd);

    printf("File copied successfully\n");
}
