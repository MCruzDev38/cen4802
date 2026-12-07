$Url = "http://localhost:8080/"
$TotalRequests = 500
$SuccessfulRequests = 0
$FailedRequests = 0

# Minimum acceptable performance for the CI quality gate
$MinimumRequestsPerSecond = 40

Write-Host "Starting Plant Care Tracker load test..."
Write-Host "Target: $Url"
Write-Host "Requests: $TotalRequests"
Write-Host ""

$Stopwatch = [System.Diagnostics.Stopwatch]::StartNew()

for ($i = 1; $i -le $TotalRequests; $i++) {
    try {
        $Response = Invoke-WebRequest -Uri $Url -UseBasicParsing

        if ($Response.StatusCode -eq 200) {
            $SuccessfulRequests++
        }
        else {
            $FailedRequests++
        }
    }
    catch {
        $FailedRequests++
    }
}

$Stopwatch.Stop()

$TotalSeconds = $Stopwatch.Elapsed.TotalSeconds
$RequestsPerSecond = $TotalRequests / $TotalSeconds

Write-Host ""
Write-Host "Load Test Results"
Write-Host "-----------------"
Write-Host "Total Requests:      $TotalRequests"
Write-Host "Successful Requests: $SuccessfulRequests"
Write-Host "Failed Requests:     $FailedRequests"
Write-Host "Total Time:          $([math]::Round($TotalSeconds, 2)) seconds"
Write-Host "Requests Per Second: $([math]::Round($RequestsPerSecond, 2))"
Write-Host ""
Write-Host "Performance Requirement: At least $MinimumRequestsPerSecond requests per second"

# Quality Gate 1: No requests may fail
if ($FailedRequests -gt 0) {
    Write-Host "PERFORMANCE TEST FAILED: One or more requests failed."
    exit 1
}

# Quality Gate 2: Application must meet minimum throughput
if ($RequestsPerSecond -lt $MinimumRequestsPerSecond) {
    Write-Host "PERFORMANCE TEST FAILED: Throughput was below the required threshold."
    exit 1
}

Write-Host "PERFORMANCE TEST PASSED: All quality requirements were met."
exit 0