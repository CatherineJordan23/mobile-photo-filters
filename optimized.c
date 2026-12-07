/*
File: optimized.c
Description: Applies optimized blur and shrpen filters to PPM images.
Author: Catherine Jordan Cano
Date: November 15, 2026
*/

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <stdint.h>

// Store the RGB color values for one pixel
typedef struct {
    int r;
    int g;
    int b;
}Pixel;

// Stores image dimensions and one contiguous pixel array
typedef struct {
    int width;
    int height;
    Pixel *pixels;
} Image;

// Function prototypes
void freeImage(Image *image);

// Limits color values to the valid RGB range
int clamp(int value) {
    if (value < 0) return 0;
    if (value > 255) return 255;
    return value;
}

// Calculates the one-dimensional index of a pixel
size_t getIndex(int x, int y, int width) {
    return (size_t)y * (size_t)width + (size_t)x;
}

// Allocates one contiguous block of memory for the image.
int allocateImage(Image *image, int width, int height) {

    image->width = 0;
    image->height = 0;
    image->pixels = NULL;

    if (width <= 0 || height <= 0) {
        return 0;
    }

    if ((size_t)width > SIZE_MAX / (size_t)height) {
        return 0;
    }

    size_t count = (size_t)width * (size_t)height;

    if (count > SIZE_MAX / sizeof(Pixel)) {
        return 0;
    }

    image->pixels = malloc(count * sizeof(Pixel));

    if (image->pixels == NULL) {
        return 0;
    }

    image->width = width;
    image->height = height;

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

    if ((size_t)width > SIZE_MAX / (size_t)height) {
        printf("Error: Image dimensions are too large.\n");
        fclose(file);
        return 0;
    }

    if (!allocateImage(image, width, height)) {
        printf("Error: Memory allocation failed.\n");
        fclose(file);
        return 0;
    }

    size_t count = (size_t)width * (size_t)height;

    for (size_t i = 0; i < count; i++) {
        Pixel *p = &image->pixels[i];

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

    fclose(file);
    return 1;
}

// Copies the original image into the output image
void copyImage(Image *original, Image *output) {
    size_t count = (size_t)original->width * (size_t)original->height;

    memcpy(output->pixels, original->pixels, count * sizeof(Pixel));

}

// Applies a blur or sharpen filter using contiguous memory.
void applyFilter(Image *original, Image *output,
                 const char *filter) {

    copyImage(original, output);

    int isBlur = strcmp(filter, "blur") == 0;

    int width = original->width;
    int height = original->height;

    for (int y = 1; y < height - 1; y++) {
        for (int x = 1; x < width - 1; x++) {

            int red = 0;
            int green = 0;
            int blue = 0;

            for (int dy = -1; dy <= 1; dy++) {
                for (int dx = -1; dx <= 1; dx++) {

                    size_t index = getIndex(
                        x + dx, y + dy, width);

                    Pixel p = original->pixels[index];

                    if (isBlur) {
                        red += p.r;
                        green += p.g;
                        blue += p.b;
                    } else {
                        int weight =
                            (dx == 0 && dy == 0) ? 9 : -1;

                        red += p.r * weight;
                        green += p.g * weight;
                        blue += p.b * weight;
                    }
                }
            }

            if (isBlur) {
                red /= 9;
                green /= 9;
                blue /= 9;
            }

            size_t index = getIndex(x, y, width);

            output->pixels[index].r = clamp(red);
            output->pixels[index].g = clamp(green);
            output->pixels[index].b = clamp(blue);
        }
    }
}

// Writes the processed image to a P3 PPM file
int writeImage(const char *filename, Image *image) {
    FILE *file = fopen(filename, "w");

    if (file == NULL) {
        printf("Error: Could not create output image.\n");
        return 0;
    }

     fprintf(file, "P3\n%d %d\n255\n",
            image->width, image->height);

    size_t count = (size_t)image->width *
                   (size_t)image->height;

    for (size_t i = 0; i < count; i++) {
        Pixel p = image->pixels[i];

        fprintf(file, "%d %d %d\n",
                p.r, p.g, p.b);
    }

    fclose(file);
    return 1;
}

// Free the single allocated image memory block
void freeImage(Image *image) {
    free(image->pixels);
    image->pixels = NULL;
}

// Runs the optimized image filtering program
int main(int argc, char *argv[]) {
    if (argc != 4) {
        printf("Usage: ./optimized input.ppm output.ppm blur|sharpen\n");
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
        printf("Error: Output memory allocation failed.\n");
        freeImage(&original);
        return 1;
    }

    clock_t start = clock();

    applyFilter(&original, &output, argv[3]);

    clock_t end = clock();

    if(!writeImage(argv[2], &output)) {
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