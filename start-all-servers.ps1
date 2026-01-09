# PowerShell script to start both backend and frontend servers

Write-Host "eBill Payment Platform - Server Starter" -ForegroundColor Cyan
Write-Host "=" * 50 -ForegroundColor Cyan
Write-Host ""

# Check if we're in the right directory
if (-not (Test-Path "artisan")) {
    Write-Host "Error: Please run this from the ebill-payment-platform directory" -ForegroundColor Red
    exit 1
}

Write-Host "This will start:" -ForegroundColor Yellow
Write-Host "  1. Laravel Backend (http://localhost:8000)" -ForegroundColor White
Write-Host "  2. React Frontend (http://localhost:8080)" -ForegroundColor White
Write-Host ""

$choice = Read-Host "Start both servers? (y/n)"
if ($choice -ne "y" -and $choice -ne "Y") {
    exit 0
}

Write-Host ""
Write-Host "Starting servers in separate windows..." -ForegroundColor Green
Write-Host ""

# Start backend in new window
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD'; Write-Host 'Laravel Backend Server' -ForegroundColor Cyan; Write-Host 'Running on http://localhost:8000' -ForegroundColor Green; Write-Host ''; php artisan serve"

# Wait a bit for backend to start
Start-Sleep -Seconds 3

# Start frontend in new window
if (Test-Path "frontend") {
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\frontend'; Write-Host 'React Frontend Server' -ForegroundColor Cyan; Write-Host 'Running on http://localhost:8080' -ForegroundColor Green; Write-Host ''; npm run dev"
} else {
    Write-Host "⚠ Frontend directory not found!" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "✓ Servers starting in separate windows" -ForegroundColor Green
Write-Host ""
Write-Host "Backend: http://localhost:8000" -ForegroundColor Cyan
Write-Host "Frontend: http://localhost:8080" -ForegroundColor Cyan
Write-Host ""
Write-Host "Wait a few seconds for servers to start, then try logging in!" -ForegroundColor Yellow

