
$versions = @(
    @{ Name = "O0"; Exe = ".\optimized_O0.exe" },
    @{ Name = "O2"; Exe = ".\optimized_O2.exe" },
    @{ Name = "O3"; Exe = ".\optimized_O3.exe" }
)

$results = @()
$trials = 7

foreach ($version in $versions) {

    $times = @()

    Write-Host "`nTesting compiler setting: $($version.Name)"

    for ($i = 1; $i -le $trials; $i++) {

        $programOutput = & $version.Exe test_1500.ppm compiler_output.ppm blur

        $timeLine = $programOutput |
            Where-Object { $_ -match "Processing time:" }

        if ($timeLine -match "Processing time:\s+([\d.]+)") {
            $times += [double]$matches[1]
        }
        else {
            throw "Could not read processing time for $($version.Name)."
        }

        Write-Host "Trial $i : $($times[-1]) seconds"
    }

    $sortedTimes = @($times | Sort-Object)
    $median = $sortedTimes[3]

    Write-Host "$($version.Name) median: $median seconds"

    $results += [PSCustomObject]@{
        Optimization = $version.Name
        MedianSeconds = $median
    }
}

$results | Export-Csv ".\compiler_benchmark_results.csv" -NoTypeInformation

Write-Host "`nCompiler benchmark complete!"
