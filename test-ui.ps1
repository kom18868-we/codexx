# Test Script for Full Project with UI
# This script tests the backend API endpoints and verifies frontend-backend connectivity

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "E-Bill Payment Platform - Full Test" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if backend server is running
Write-Host "Checking backend server..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://localhost:8000" -Method GET -TimeoutSec 5 -UseBasicParsing
    Write-Host "Backend server is running" -ForegroundColor Green
} catch {
    Write-Host "Backend server is not running. Please start it with: php artisan serve" -ForegroundColor Red
    exit 1
}

# Test API endpoints
Write-Host ""
Write-Host "Testing API endpoints..." -ForegroundColor Yellow

# Test CSRF cookie endpoint
Write-Host "  Testing CSRF cookie endpoint..." -ForegroundColor Gray
try {
    $csrfResponse = Invoke-WebRequest -Uri "http://localhost:8000/sanctum/csrf-cookie" -Method GET -SessionVariable session -UseBasicParsing
    Write-Host "  CSRF cookie endpoint working" -ForegroundColor Green
} catch {
    Write-Host "  CSRF cookie endpoint failed" -ForegroundColor Red
}

# Test registration endpoint
Write-Host "  Testing registration endpoint..." -ForegroundColor Gray
$testUser = @{
    name = "Test User $(Get-Date -Format 'yyyyMMddHHmmss')"
    email = "test$(Get-Date -Format 'yyyyMMddHHmmss')@example.com"
    password = "Password123!"
    password_confirmation = "Password123!"
} | ConvertTo-Json

try {
    $registerResponse = Invoke-WebRequest -Uri "http://localhost:8000/api/register" `
        -Method POST `
        -ContentType "application/json" `
        -Body $testUser `
        -WebSession $session `
        -UseBasicParsing
    Write-Host "  Registration endpoint working" -ForegroundColor Green
    $registerData = $registerResponse.Content | ConvertFrom-Json
    Write-Host "    User created: $($registerData.user.email)" -ForegroundColor Gray
} catch {
    Write-Host "  Registration endpoint failed: $($_.Exception.Message)" -ForegroundColor Red
}

# Test login endpoint
Write-Host "  Testing login endpoint..." -ForegroundColor Gray
$loginData = @{
    email = "admin@example.com"
    password = "password"
} | ConvertTo-Json

$token = $null
try {
    $loginResponse = Invoke-WebRequest -Uri "http://localhost:8000/api/login" `
        -Method POST `
        -ContentType "application/json" `
        -Body $loginData `
        -WebSession $session `
        -UseBasicParsing
    Write-Host "  Login endpoint working" -ForegroundColor Green
    $loginResponseData = $loginResponse.Content | ConvertFrom-Json
    if ($loginResponseData.token) {
        $token = $loginResponseData.token
        Write-Host "    Token received: $($token.Substring(0, [Math]::Min(20, $token.Length)))..." -ForegroundColor Gray
    }
} catch {
    Write-Host "  Login endpoint failed: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "    Note: This is expected if admin@example.com doesn't exist" -ForegroundColor Yellow
}

# Test authenticated endpoints (if we have a token)
Write-Host ""
Write-Host "Testing authenticated endpoints..." -ForegroundColor Yellow

# Test dashboard endpoint
Write-Host "  Testing dashboard endpoint..." -ForegroundColor Gray
if ($token) {
    try {
        $headers = @{
            "Accept" = "application/json"
            "Authorization" = "Bearer $token"
        }
        $dashboardResponse = Invoke-WebRequest -Uri "http://localhost:8000/api/dashboard" `
            -Method GET `
            -Headers $headers `
            -WebSession $session `
            -UseBasicParsing
        Write-Host "  Dashboard endpoint working" -ForegroundColor Green
    } catch {
        Write-Host "  Dashboard endpoint failed" -ForegroundColor Yellow
    }
} else {
    Write-Host "  Dashboard endpoint skipped (no token)" -ForegroundColor Gray
}

# Test invoices endpoint
Write-Host "  Testing invoices endpoint..." -ForegroundColor Gray
if ($token) {
    try {
        $headers = @{
            "Accept" = "application/json"
            "Authorization" = "Bearer $token"
        }
        $invoicesResponse = Invoke-WebRequest -Uri "http://localhost:8000/api/invoices" `
            -Method GET `
            -Headers $headers `
            -WebSession $session `
            -UseBasicParsing
        Write-Host "  Invoices endpoint working" -ForegroundColor Green
    } catch {
        Write-Host "  Invoices endpoint failed" -ForegroundColor Yellow
    }
} else {
    Write-Host "  Invoices endpoint skipped (no token)" -ForegroundColor Gray
}

# Check frontend
Write-Host ""
Write-Host "Checking frontend..." -ForegroundColor Yellow
try {
    $frontendResponse = Invoke-WebRequest -Uri "http://localhost:8080" -Method GET -TimeoutSec 5 -UseBasicParsing
    Write-Host "Frontend server is running" -ForegroundColor Green
} catch {
    Write-Host "Frontend server is not running. Please start it with: cd frontend; npm run dev" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Test Summary" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Backend: http://localhost:8000" -ForegroundColor White
Write-Host "Frontend: http://localhost:8080" -ForegroundColor White
Write-Host ""
Write-Host "To test the full UI:" -ForegroundColor Yellow
Write-Host "1. Open http://localhost:8080 in your browser" -ForegroundColor White
Write-Host "2. Try registering a new user" -ForegroundColor White
Write-Host "3. Try logging in with existing credentials" -ForegroundColor White
Write-Host "4. Navigate through the dashboard" -ForegroundColor White
Write-Host ""
