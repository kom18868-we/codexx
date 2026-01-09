# PowerShell script to check if Laravel backend is running

Write-Host "Checking Laravel Backend Status..." -ForegroundColor Cyan
Write-Host ""

# Check if port 8000 is in use
$port8000 = Get-NetTCPConnection -LocalPort 8000 -ErrorAction SilentlyContinue

if ($port8000) {
    Write-Host "✓ Port 8000 is in use" -ForegroundColor Green
    Write-Host "  Backend server might be running" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Test the connection:" -ForegroundColor Cyan
    Write-Host "  Open: http://localhost:8000" -ForegroundColor White
    Write-Host "  Or: http://127.0.0.1:8000" -ForegroundColor White
} else {
    Write-Host "✗ Port 8000 is NOT in use" -ForegroundColor Red
    Write-Host ""
    Write-Host "Backend server is NOT running!" -ForegroundColor Red
    Write-Host ""
    Write-Host "To start the backend:" -ForegroundColor Yellow
    Write-Host "  1. Open a terminal" -ForegroundColor White
    Write-Host "  2. cd ebill-payment-platform" -ForegroundColor White
    Write-Host "  3. php artisan serve" -ForegroundColor White
    Write-Host ""
}

# Try to connect to the server
Write-Host "Testing connection to http://localhost:8000..." -ForegroundColor Cyan
try {
    $response = Invoke-WebRequest -Uri "http://localhost:8000" -Method GET -TimeoutSec 3 -UseBasicParsing -ErrorAction Stop
    Write-Host "✓ Backend is responding!" -ForegroundColor Green
    Write-Host "  Status: $($response.StatusCode)" -ForegroundColor White
} catch {
    Write-Host "✗ Cannot connect to backend" -ForegroundColor Red
    Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Make sure to run: php artisan serve" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Testing API endpoint..." -ForegroundColor Cyan
try {
    $apiResponse = Invoke-WebRequest -Uri "http://localhost:8000/api/user" -Method GET -TimeoutSec 3 -UseBasicParsing -ErrorAction Stop
    Write-Host "✓ API endpoint is accessible" -ForegroundColor Green
} catch {
    if ($_.Exception.Response.StatusCode -eq 401) {
        Write-Host "✓ API endpoint is working (401 = not authenticated, which is expected)" -ForegroundColor Green
    } else {
        Write-Host "⚠ API endpoint issue: $($_.Exception.Message)" -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "Done!" -ForegroundColor Cyan

