# Plant Care Tracker automated performance test

$Url = "http://localhost:8080/"
$RequestCount = 500

$SuccessfulRequests = 0
$FailedRequests = 0

Write-Host "Starting Plant Care Tracker load test..."
Write-Host "Target: $Url"
Write-Host "Requests: $RequestCount"
Write-Host ""

$Stopwatch = [System.Diagnostics.Stopwatch]::StartNew()

for ($i = 1; $i -le $RequestCount; $i++) {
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
$RequestsPerSecond = $RequestCount / $TotalSeconds

Write-Host ""
Write-Host "Load Test Results"
Write-Host "-----------------"
Write-Host "Total Requests:      $RequestCount"
Write-Host "Successful Requests: $SuccessfulRequests"
Write-Host "Failed Requests:     $FailedRequests"
Write-Host ("Total Time:          {0:N2} seconds" -f $TotalSeconds)
Write-Host ("Requests Per Second: {0:N2}" -f $RequestsPerSecond)