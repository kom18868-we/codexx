# PowerShell script to start Laravel backend server

Write-Host "Starting Laravel Backend Server..." -ForegroundColor Cyan
Write-Host ""

# Check if we're in the right directory
if (-not (Test-Path "artisan")) {
    Write-Host "Error: artisan file not found!" -ForegroundColor Red
    Write-Host "Please run this script from the ebill-payment-platform directory" -ForegroundColor Yellow
    exit 1
}

# Check if port 8000 is already in use
$portCheck = Get-NetTCPConnection -LocalPort 8000 -ErrorAction SilentlyContinue
if ($portCheck) {
    Write-Host "⚠ Port 8000 is already in use!" -ForegroundColor Yellow
    Write-Host "   Another server might be running on this port." -ForegroundColor Yellow
    Write-Host ""
    $choice = Read-Host "Do you want to continue anyway? (y/n)"
    if ($choice -ne "y" -and $choice -ne "Y") {
        exit 0
    }
}

Write-Host "Starting server on http://localhost:8000" -ForegroundColor Green
Write-Host ""
Write-Host "Keep this window open while the server is running!" -ForegroundColor Yellow
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host ""
Write-Host "=" * 50 -ForegroundColor Cyan
Write-Host ""

# Start the server
php artisan serve

