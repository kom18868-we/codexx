# Simple Interface Test Script
# Tests Web Routes, API Endpoints, and Frontend-Backend Integration

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "E-Bill Payment Platform - Interface Test" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$backendUrl = "http://localhost:8000"
$frontendUrl = "http://localhost:8080"
$apiUrl = "$backendUrl/api"
$passed = 0
$failed = 0

function Test-Url {
    param(
        [string]$Name,
        [string]$Url,
        [string]$Method = "GET",
        [hashtable]$Headers = @{},
        [string]$Body = $null,
        [int]$ExpectedStatus = 200
    )
    
    Write-Host "  Testing: $Name" -ForegroundColor Gray -NoNewline
    
    try {
        $params = @{
            Uri = $Url
            Method = $Method
            Headers = $Headers
            TimeoutSec = 10
            UseBasicParsing = $true
            ErrorAction = "Stop"
        }
        
        if ($Body) {
            $params.ContentType = "application/json"
            $params.Body = $Body
        }
        
        $response = Invoke-WebRequest @params
        $status = $response.StatusCode
        
        if ($status -eq $ExpectedStatus) {
            Write-Host " ✓ PASSED" -ForegroundColor Green
            $script:passed++
            return $true
        } else {
            Write-Host " ✗ FAILED (Status: $status, Expected: $ExpectedStatus)" -ForegroundColor Red
            $script:failed++
            return $false
        }
    } catch {
        $statusCode = $null
        if ($_.Exception.Response) {
            $statusCode = $_.Exception.Response.StatusCode.value__
        }
        
        if ($statusCode -and $statusCode -eq $ExpectedStatus) {
            Write-Host " ✓ PASSED" -ForegroundColor Green
            $script:passed++
            return $true
        } else {
            if ($statusCode) {
                Write-Host " ✗ FAILED (Status: $statusCode, Expected: $ExpectedStatus)" -ForegroundColor Red
            } else {
                Write-Host " ✗ FAILED (Connection Error)" -ForegroundColor Red
            }
            $script:failed++
            return $false
        }
    }
}

# Check servers
Write-Host "Checking Servers..." -ForegroundColor Yellow
Write-Host ""

Write-Host "Backend Server..." -ForegroundColor Gray -NoNewline
try {
    $null = Invoke-WebRequest -Uri $backendUrl -Method GET -TimeoutSec 5 -UseBasicParsing
    Write-Host " ✓ Running" -ForegroundColor Green
} catch {
    Write-Host " ✗ Not Running" -ForegroundColor Red
    Write-Host "   Start with: php artisan serve" -ForegroundColor Yellow
    exit 1
}

Write-Host "Frontend Server..." -ForegroundColor Gray -NoNewline
try {
    $null = Invoke-WebRequest -Uri $frontendUrl -Method GET -TimeoutSec 5 -UseBasicParsing
    Write-Host " ✓ Running" -ForegroundColor Green
} catch {
    Write-Host " ✗ Not Running" -ForegroundColor Yellow
    Write-Host "   Start with: cd frontend; npm run dev" -ForegroundColor Yellow
}

Write-Host ""

# Test Public API Endpoints
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "1. Public API Endpoints" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Test-Url -Name "CSRF Cookie" -Url "$apiUrl/sanctum/csrf-cookie" -Method "GET"

# Registration
$testEmail = "test$(Get-Date -Format 'yyyyMMddHHmmss')@test.com"
$registerBody = @{
    name = "Test User"
    email = $testEmail
    password = "Password123!"
    password_confirmation = "Password123!"
} | ConvertTo-Json

Test-Url -Name "Registration" -Url "$apiUrl/register" -Method "POST" -Body $registerBody -ExpectedStatus 201

# Login
$loginBody = @{
    email = $testEmail
    password = "Password123!"
} | ConvertTo-Json

$authToken = $null
try {
    $loginResponse = Invoke-WebRequest -Uri "$apiUrl/login" `
        -Method POST `
        -ContentType "application/json" `
        -Body $loginBody `
        -UseBasicParsing
    $loginData = $loginResponse.Content | ConvertFrom-Json
    $authToken = $loginData.token
    Write-Host "  Login successful, token obtained" -ForegroundColor Green
} catch {
    Write-Host "  Login failed, trying admin account..." -ForegroundColor Yellow
    $adminLoginBody = @{
        email = "admin@example.com"
        password = "password"
    } | ConvertTo-Json
    try {
        $loginResponse = Invoke-WebRequest -Uri "$apiUrl/login" `
            -Method POST `
            -ContentType "application/json" `
            -Body $adminLoginBody `
            -UseBasicParsing
        $loginData = $loginResponse.Content | ConvertFrom-Json
        $authToken = $loginData.token
        Write-Host "  Admin login successful" -ForegroundColor Green
    } catch {
        Write-Host "  Admin login failed" -ForegroundColor Red
    }
}

Write-Host ""

# Test Authenticated Endpoints
if ($authToken) {
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "2. Authenticated API Endpoints" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""
    
    $authHeaders = @{
        "Accept" = "application/json"
        "Authorization" = "Bearer $authToken"
    }
    
    Test-Url -Name "Get Current User" -Url "$apiUrl/user" -Headers $authHeaders
    Test-Url -Name "Dashboard" -Url "$apiUrl/dashboard" -Headers $authHeaders
    Test-Url -Name "Profile" -Url "$apiUrl/profile" -Headers $authHeaders
    Test-Url -Name "List Invoices" -Url "$apiUrl/invoices" -Headers $authHeaders
    Test-Url -Name "List Payments" -Url "$apiUrl/payments" -Headers $authHeaders
    Test-Url -Name "List Payment Methods" -Url "$apiUrl/payment-methods" -Headers $authHeaders
    Test-Url -Name "List Tickets" -Url "$apiUrl/tickets" -Headers $authHeaders
    
    Write-Host ""
}

# Test Web Routes
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "3. Web Routes (Pages)" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Test-Url -Name "Root Route" -Url $backendUrl -ExpectedStatus 302
Test-Url -Name "Login Page" -Url "$backendUrl/login" -ExpectedStatus 200
Test-Url -Name "Register Page" -Url "$backendUrl/register" -ExpectedStatus 200
Test-Url -Name "Dashboard (Unauthenticated)" -Url "$backendUrl/dashboard" -ExpectedStatus 302
Test-Url -Name "Invoices (Unauthenticated)" -Url "$backendUrl/invoices" -ExpectedStatus 302
Test-Url -Name "Payments (Unauthenticated)" -Url "$backendUrl/payments" -ExpectedStatus 302

Write-Host ""

# Summary
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Test Summary" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Total Tests: $($passed + $failed)" -ForegroundColor White
Write-Host "Passed: $passed" -ForegroundColor Green
Write-Host "Failed: $failed" -ForegroundColor Red
Write-Host ""
Write-Host "Backend: $backendUrl" -ForegroundColor White
Write-Host "Frontend: $frontendUrl" -ForegroundColor White
Write-Host "API: $apiUrl" -ForegroundColor White
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "1. Test UI at $frontendUrl" -ForegroundColor White
Write-Host "2. Test login/registration" -ForegroundColor White
Write-Host "3. Test invoice management" -ForegroundColor White
Write-Host "4. Test payment processing" -ForegroundColor White
Write-Host ""

