# Mobile Photo Filters
A C program that applies blur and sharpen filters to digital images, with a focus on memory management and performance optimization.

## Project Description

This project compares two implementations of image filters:

- **Baseline:** Uses separately allocated rows of pixels.
- **Optimized:** Uses one contiguous block of memory to improve memory access and reduce allocations.

The program supports two filters:

- Blur
- Sharpen

Images use the PPM (Portable Pixmap) P3 format.

## Project Files

- `baseline.c` - Original image filtering implementation.
- `optimized.c` - Optimized image filtering implementation.
- `test.ppm` - Small test image.
- `test_100.ppm` - 100 x 100 test image.
- `test_500.ppm` - 500 x 500 test image.
- `test_1000.ppm` - 1000 x 1000 test image.

## Requirements

- GCC compiler
-PPM image files in P3 format

## Compilation

Compile the baseline version:

```bash
gcc -Wall baseline.c -o baseline
```

Compile the optimized version:

```bash
gcc -Wall optimized.c -o optimized
```

## Running the Program

Run the baseline version:

```bash
./baseline test.ppm blur_output.ppm blur
```

Run the optimized version:

```bash
./optimized test.ppm optimized_blur.ppm blur
```

To use the sharpen filter, replace `blur` with `sharpen`.

On Windows PowerShell, use these commands instead:

```powershell
.\baseline.exe test.ppm blur_output.ppm blur
.\optimized.exe test.ppm optimized_blur.ppm blur
```

## Performance Testing

Both versions were tested using 100 x 100, 500 x 500, and 1000 x 1000 images. Each test was run 10 times, and the median processing time was recorded.

The optimized version uses contiguous memory, `memcpy()`, and fewer repeated filter checks to improve performance.

## Expected Output

The program creates a new PPM image containing the selected filter. It also displays the processing time in seconds.

The baseline and optimized versions should produce identical output images for the same input and filter.## Compilation

Compile the baseline version:

```bash
gcc -Wall baseline.c -o baseline
```

Compile the optimized version:

```bash
gcc -Wall optimized.c -o optimized
```

## Running the Program

Run the baseline version:

```bash
./baseline test.ppm blur_output.ppm blur
```

Run the optimized version:

```bash
./optimized test.ppm optimized_blur.ppm blur
```

To use the sharpen filter, replace `blur` with `sharpen`.

On Windows PowerShell, use these commands instead:

```powershell
.\baseline.exe test.ppm blur_output.ppm blur
.\optimized.exe test.ppm optimized_blur.ppm blur
```

## Performance Testing

Both versions were tested using 100 x 100, 500 x 500, and 1000 x 1000 images. Each test was run 10 times, and the median processing time was recorded.

The optimized version uses contiguous memory, `memcpy()`, and fewer repeated filter checks to improve performance.## Compilation

Compile the baseline version:

```bash
gcc -Wall baseline.c -o baseline
```

Compile the optimized version:

```bash
gcc -Wall optimized.c -o optimized
```

## Running the Program

Run the baseline version:

```bash
./baseline test.ppm blur_output.ppm blur
```

Run the optimized version:

```bash
./optimized test.ppm optimized_blur.ppm blur
```

To use the sharpen filter, replace `blur` with `sharpen`.

On Windows PowerShell, use these commands instead:

```powershell
.\baseline.exe test.ppm blur_output.ppm blur
.\optimized.exe test.ppm optimized_blur.ppm blur
```

## Performance Testing

Both versions were tested using 100 x 100, 500 x 500, and 1000 x 1000 images. Each test was run 10 times, and the median processing time was recorded.

The optimized version uses contiguous memory, `memcpy()`, and fewer repeated filter checks to improve performance.