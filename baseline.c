/*
* File: baseline.c
Description: APplies blur and sharpen filters to PPM images.
Author: Catherine Jordan Cano
Date: November 15, 2026
*/

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <stdint.h>

// Stores the RGB color values for one pixel
typedef struct {
    int r;
    int g;
    int b;

} Pixel;

// Stores image dimensions and separately allocated pixel rows.
typedef struct {
    int width;
    int height;
    Pixel **pixels;
} Image;

// Function prototypes
void freeImage(Image *image);

// Limit color values to the valid RGB range.
int clamp(int value) {
    if (value < 0) return 0;
    if (value > 255) return 255;
    return value;
}

// Allocates memory for the image, one row at a time.
int allocateImage(Image *image, int width, int height) {
    if (width <= 0 || height <= 0 ||
    (size_t)height > SIZE_MAX / sizeof(Pixel *) ||
    (size_t)width > SIZE_MAX / sizeof(Pixel)) {
    return 0;
}

image->width = width;
image->height = height;
image->pixels = NULL;

image->pixels = malloc((size_t)height * sizeof(Pixel *));

    if (image->pixels == NULL) {
        return 0;
    }

    for (int y =0; y < height; y++) {
        image->pixels[y] = malloc(width * sizeof(Pixel));

        if (image->pixels[y] == NULL) {
            for (int i = 0; i < y; i++) {
                free(image->pixels[i]);
            }

            free(image->pixels);
            image->pixels = NULL;
            return 0;
        }
    }
    return 1;
}

// Reads a P3 PPM image file.
int readImage(const char *filename, Image *image) {
    FILE *file = fopen(filename, "r");

    if (file == NULL) {
        printf("Error: Could not open input image.\n");
        return 0;
    }

    char format[3];
    int width, height, maxColor;

    if (fscanf(file, "%2s", format) != 1 ||
        strcmp(format, "P3") != 0) {
        printf("Error: Only P3 PPM images are supported.\n");
        fclose(file);
        return 0;
    }

    if (fscanf(file, "%d %d %d",
               &width, &height, &maxColor) != 3 ||
        width <= 0 || height <= 0 || maxColor != 255) {
        printf("Error: Invalid image dimensions or color range.\n");
        fclose(file);
        return 0;
    }

    if (!allocateImage(image, width, height)) {
        printf("Error: Memory allocation failed.\n");
        fclose(file);
        return 0;
    }

    for (int y = 0; y < height; y++) {
        for (int x = 0; x < width; x++) {
            Pixel *p = &image->pixels[y][x];

            if (fscanf(file, "%d %d %d",
                       &p->r, &p->g, &p->b) != 3 ||
                p->r < 0 || p->r > 255 ||
                p->g < 0 || p->g > 255 ||
                p->b < 0 || p->b > 255) {
                printf("Error: Invalid pixel data.\n");
                fclose(file);
                freeImage(image);
                return 0;
            }
        }
    }
    fclose(file);
    return 1;
}

// Copies the original image into the output image
void copyImage(Image *original, Image *output) {
    for (int y = 0; y < original->height; y++) {
        for (int x = 0; x < original->width; x++) {
            output->pixels[y][x] = original->pixels[y][x];
        }
    }
}

// Applies a blur or sharpen filter to the image
void applyFilter(Image *original, Image *output,
                 const char *filter) {

    copyImage(original, output);

    for (int y = 1; y < original->height - 1; y++) {
        for (int x = 1; x < original->width - 1; x++) {

            int red = 0;
            int green = 0;
            int blue = 0;

            for (int dy = -1; dy <= 1; dy++) {
                for (int dx = -1; dx <= 1; dx++) {

                    Pixel p = original->pixels[y + dy][x + dx];

                    if (strcmp(filter, "blur") == 0) {
                        red += p.r;
                        green += p.g;
                        blue += p.b;
                    } else {
                        int weight = (dx == 0 && dy == 0) ? 9 : -1;

                        red += p.r * weight;
                        green += p.g * weight;
                        blue += p.b * weight;
                    }
                }
            }

            if (strcmp(filter, "blur") == 0) {
                red /= 9;
                green /= 9;
                blue /= 9;
            }

            output->pixels[y][x].r = clamp(red);
            output->pixels[y][x].g = clamp(green);
            output->pixels[y][x].b = clamp(blue);
        }
    }
}

// Writes the processed image to a P3 PPm file
int writeImage(const char *filename, Image *image) {
    FILE *file = fopen(filename, "w");

    if (file == NULL) {
        printf("Error: Could not create output image.\n");
        return 0;
    }

    fprintf(file, "P3\n%d %d\n255\n",
    image->width, image->height);

    for (int y = 0; y < image->height; y++) {
        for (int x = 0; x < image->width; x++) {
            Pixel p = image->pixels[y][x];

            fprintf(file, "%d %d %d\n",
            p.r, p.g, p.b);
        }
    }

    fclose(file);
    return 1;
}

// Frees every allocated image row and the row pointer array
void freeImage(Image *image) {
    if (image->pixels != NULL) {
        for (int y = 0; y < image->height; y++) {
            free(image->pixels[y]);
        }

        free(image->pixels);
        image->pixels = NULL;
    }
}

// Runs the image filtering program
int main(int argc, char *argv[]) {

    if (argc != 4) {
        printf("Usage: ./baseline input.ppm output.ppm blur|sharpen\n");
        return 1;
    }

    if (strcmp(argv[3], "blur") != 0 &&
        strcmp(argv[3], "sharpen") != 0) {
            printf("Error: Filter must be blur or sharpen.\n");
            return 1;
        }

        Image original = {0};
        Image output = {0};

        if (!readImage(argv[1], &original)) {
            freeImage(&original);
            return 1;
        }

        if (!allocateImage(&output, original.width, original.height)) {
            printf("Error: Output memory allocation failed. \n");
            freeImage(&original);
            return 1;
        }

        clock_t start = clock();

        applyFilter(&original, &output, argv[3]);

        clock_t end = clock();

        if (!writeImage(argv[2], &output)) {
            freeImage(&original);
            freeImage(&output);
            return 1;
        }

        double elapsed = (double)(end - start) / CLOCKS_PER_SEC;

        printf("Filter: %s\n", argv[3]);
        printf("Image size: %d x %d\n",
                original.width, original.height);
        printf("Processing time: %.6f seconds\n", elapsed);
        printf("Output saved to: %s\n", argv[2]);

        freeImage(&original);
        freeImage(&output);

        return 0;
}