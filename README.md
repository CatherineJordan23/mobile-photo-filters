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
- `test_250.ppm` - 250 x 250 test image.
- `test_500.ppm` - 500 x 500 test image.
- `test_750.ppm` - 750 x 750 test image.
- `test_1000.ppm` - 1000 x 1000 test image.
- `test_1500.ppm` - 1500 x 1500 test image.
- benchmark.ps1 - Runs performance benchmarks for both implementations.
- benchmark_results.csv - Stores benchmark trial reuslts.
- compiler_benchmark.ps1 - Compares compiler optimization levels.
- compiler_benchmark_results.csv - Stores compiler benchmark results.
- baseline_O2.s - Assembly generated from the baseline implementation.
- optimized_O2.s - Assembly generated from the optimized implementation.

Assembly screenshots from Compiler Explorer are also included in the project.

## Requirements

- GCC compiler
-PPM image files in P3 format

## Compilation

Compile the baseline version:

```bash
gcc -Wall -Wextra -std=c11 baseline.c -o baseline
```

Compile the optimized version:

```bash
gcc -Wall -Wextra -std=c11 optimized.c -o optimized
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

Both implementations were benchmarked using four image sizes:

500 x 500

750 x 750

1000 x 1000

1500 x 1500

Each version was tested seven times per image size. The median processing time was used to reduce the effect of individual timing variations.

## Benchmark Results
Image Size  Baseline Median  Optimized Median  Speedup

500 x 500      0.032 s          0.016 s        2.00x
750 x 750      0.067 s          0.033 s        2.03x
1000 x 1000    0.116 s          0.055 s        2.11x
1500 x 1500    0.266 s          0.119 s        2.24x

The optimized implementation consistently performed faster than the baseline. At 1500 x 1500, it reduced processing time by approximately 55.3%.

## Optimization Techniques
The optimized implementation uses three primary techniques:

1. Contiguous memory allocation: Stores pixels in one continuous memory block instead of separately allocating each row.

2. Memory copying with memcpy(): Copies image data more efficiently than manually copying individual pixels.

3. Reduced repeated checks: Determines which filter is being used before entering the pixel-processing loops instead of repeatedly checking inside them.

These changes improve memory access patterns and reduce unnecessary operations.

## Compiler Optimization Comparison

The optimized implementation was also compiled using three GCC optimization levels:

-O0: No compiler optimization.

-O2: Standard compiler optimization.

-O3: More aggressive compiler optimization.

Each version was tested seven times using a 1500 x 1500 image.

Compiler Setting     Median Processing Time
-O0                  0.111 seconds
-O2                  0.035 seconds
-O3                  0.016 seconds

The -O3 version was approximately 6.94 times faster than the -O0 version in these tests.

All three compiler versions produced identical output images.

## Assembly Analysis
Assembly output was generated using GCC with the -O2 optimization level.

The baseline and optimized implementations were compared using Compiler Explorer.

The comparison focused on:
- Memory access and pixel indexing.
- Memory copying operations.
- Repeated conditional checks.
- Compiler-generated optimizations.

The assembly files and screenshots are included as supporting evidence.

### Baseline Assembly

![Baseline Assembly](screenshots/baseline_assembly_O2.png)

### Optimized Assembly

![Optimized Assembly](screenshots/optimized_assembly_O2.png)

## Correctness and Testing

Both implementations were tested using blur and sharpen filters.

Their output images were compared using the Windows file comparison command:

fc.exe /b baseline_output.ppm optimized_output.ppm

The tested outputs produced no differences.

Additional testing included invalid image data, invalid filter arguments, and successful processing of larger images.

Both programs compiled successfully using -Wall -Wextra -std=c11 without warnings.

## Conclusion 

The project demonstrates how memory layout, efficient copying, and reducing repeated operations can improve program performance.

The optimized implementation consistently outperformed the baseline implementation, with the largest tested image showing approximately a 55.3% reduction in processing time.

Compiler optimization also had a significant impact, with -O3 producing the fastest results in the compiler comparison.