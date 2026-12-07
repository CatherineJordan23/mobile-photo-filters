
# Run 7 benchmark trials for each image size and version.

$images = @(
    "test_500.ppm",
    "test_750.ppm",
    "test_1000.ppm",
    "test_1500.ppm"
)

$versions = @(
    @{ Name = "Baseline"; Exe = ".\baseline.exe" },
    @{ Name = "Optimized"; Exe = ".\optimized.exe" }
)

$trials = 7
$results = @()

foreach ($image in $images) {

    $size = [System.IO.Path]::GetFileNameWithoutExtension($image) -replace "test_", ""

    Write-Host "`nBenchmarking image size: $size x $size"

    foreach ($version in $versions) {

        $times = @()

        for ($i = 1; $i -le $trials; $i++) {

            $outputFile = "benchmark_output.ppm"

            $programOutput = & $version.Exe $image $outputFile blur

            $timeLine = $programOutput |
                Where-Object { $_ -match "Processing time:" }

            if ($timeLine -match "Processing time:\s+([\d.]+)") {
                $times += [double]$matches[1]
            }
            else {
                throw "Could not read processing time for $image using $($version.Name)."
            }

            Write-Host "$($version.Name) trial $i : $($times[-1]) seconds"
        }

        $sortedTimes = @($times | Sort-Object)
        $median = $sortedTimes[3]

        foreach ($i in 0..($times.Count - 1)) {
            $results += [PSCustomObject]@{
                Size = $size
                Version = $version.Name
                Trial = $i + 1
                Seconds = $times[$i]
            }
        }

        Write-Host "$($version.Name) median: $median seconds"
    }
}

$results | Export-Csv ".\benchmark_results.csv" -NoTypeInformation

Write-Host "`nBenchmark complete!"
Write-Host "Results saved to benchmark_results.csv"
