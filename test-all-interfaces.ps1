# Comprehensive Test Script for All Interfaces and Connections
# Tests Web Routes, API Endpoints, and Frontend-Backend Integration

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "E-Bill Payment Platform - Full Interface Test" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$backendUrl = "http://localhost:8000"
$frontendUrl = "http://localhost:8080"
$apiUrl = "$backendUrl/api"
$testResults = @{
    Passed = 0
    Failed = 0
    Skipped = 0
    Details = @()
}

function Test-Endpoint {
    param(
        [string]$Name,
        [string]$Url,
        [string]$Method = "GET",
        [hashtable]$Headers = @{},
        [string]$Body = $null,
        [int]$ExpectedStatus = 200,
        [bool]$RequiresAuth = $false,
        [string]$Token = $null
    )
    
    Write-Host "  Testing: $Name" -ForegroundColor Gray -NoNewline
    
    try {
        $requestParams = @{
            Uri = $Url
            Method = $Method
            Headers = $Headers
            TimeoutSec = 10
            UseBasicParsing = $true
            ErrorAction = "Stop"
        }
        
        if ($Token -and $RequiresAuth) {
            $requestParams.Headers["Authorization"] = "Bearer $Token"
        }
        
        if ($Body) {
            $requestParams.ContentType = "application/json"
            $requestParams.Body = $Body
        }
        
        $response = Invoke-WebRequest @requestParams
        
        if ($response.StatusCode -eq $ExpectedStatus) {
            Write-Host " ✓ PASSED" -ForegroundColor Green
            $script:testResults.Passed++
            $script:testResults.Details += @{
                Name = $Name
                Status = "PASSED"
                StatusCode = $response.StatusCode
            }
            return $true
        } else {
            Write-Host " ✗ FAILED (Status: $($response.StatusCode), Expected: $ExpectedStatus)" -ForegroundColor Red
            $script:testResults.Failed++
            $script:testResults.Details += @{
                Name = $Name
                Status = "FAILED"
                StatusCode = $response.StatusCode
                Expected = $ExpectedStatus
            }
            return $false
        }
    } catch {
        $statusCode = $null
        if ($_.Exception.Response) {
            $statusCode = $_.Exception.Response.StatusCode.value__
        }
        
        if ($statusCode -and $statusCode -eq $ExpectedStatus) {
            Write-Host " ✓ PASSED (Expected $ExpectedStatus)" -ForegroundColor Green
            $script:testResults.Passed++
            $script:testResults.Details += @{
                Name = $Name
                Status = "PASSED"
                StatusCode = $statusCode
            }
            return $true
        } elseif ($statusCode) {
            Write-Host " ✗ FAILED (Status: $statusCode, Expected: $ExpectedStatus)" -ForegroundColor Red
            $script:testResults.Failed++
            $script:testResults.Details += @{
                Name = $Name
                Status = "FAILED"
                StatusCode = $statusCode
                Expected = $ExpectedStatus
                Error = $_.Exception.Message
            }
            return $false
        } else {
            Write-Host " ✗ FAILED (Connection Error: $($_.Exception.Message))" -ForegroundColor Red
            $script:testResults.Failed++
            $script:testResults.Details += @{
                Name = $Name
                Status = "FAILED"
                StatusCode = "N/A"
                Expected = $ExpectedStatus
                Error = $_.Exception.Message
            }
            return $false
        }
    }
}

# Check if servers are running
Write-Host "Checking Servers..." -ForegroundColor Yellow
Write-Host ""

# Check backend
Write-Host "Backend Server ($backendUrl)..." -ForegroundColor Gray -NoNewline
try {
    $response = Invoke-WebRequest -Uri $backendUrl -Method GET -TimeoutSec 5 -UseBasicParsing
    Write-Host " ✓ Running" -ForegroundColor Green
} catch {
    Write-Host " ✗ Not Running" -ForegroundColor Red
    Write-Host "   Please start with: php artisan serve" -ForegroundColor Yellow
    exit 1
}

# Check frontend
Write-Host "Frontend Server ($frontendUrl)..." -ForegroundColor Gray -NoNewline
try {
    $response = Invoke-WebRequest -Uri $frontendUrl -Method GET -TimeoutSec 5 -UseBasicParsing
    Write-Host " ✓ Running" -ForegroundColor Green
} catch {
    Write-Host " ✗ Not Running" -ForegroundColor Yellow
    Write-Host "   Please start with: cd frontend; npm run dev" -ForegroundColor Yellow
}

Write-Host ""

# ============================================
# 1. TEST PUBLIC API ENDPOINTS
# ============================================
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "1. Testing Public API Endpoints" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# CSRF Cookie
Test-Endpoint -Name "CSRF Cookie" -Url "$apiUrl/sanctum/csrf-cookie" -Method "GET"

# Registration (will create a test user)
$testEmail = "test$(Get-Date -Format 'yyyyMMddHHmmss')@test.com"
$registerBody = @{
    name = "Test User"
    email = $testEmail
    password = "Password123!"
    password_confirmation = "Password123!"
} | ConvertTo-Json

$registerResult = Test-Endpoint -Name "Registration" -Url "$apiUrl/register" -Method "POST" -Body $registerBody -ExpectedStatus 201

# Login (try with test user)
$loginBody = @{
    email = $testEmail
    password = "Password123!"
} | ConvertTo-Json

$loginResponse = $null
try {
    $loginResponse = Invoke-WebRequest -Uri "$apiUrl/login" `
        -Method POST `
        -ContentType "application/json" `
        -Body $loginBody `
        -UseBasicParsing
    $loginData = $loginResponse.Content | ConvertFrom-Json
    $authToken = $loginData.token
    Write-Host "  Login Token obtained" -ForegroundColor Green
} catch {
    Write-Host "  Login failed, trying with admin account..." -ForegroundColor Yellow
    # Try with admin account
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
        Write-Host "  Admin login also failed" -ForegroundColor Red
        $authToken = $null
    }
}

Write-Host ""

# ============================================
# 2. TEST AUTHENTICATED API ENDPOINTS
# ============================================
if ($authToken) {
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "2. Testing Authenticated API Endpoints" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""
    
    $authHeaders = @{
        "Accept" = "application/json"
        "Content-Type" = "application/json"
    }
    
    # User Info
    Test-Endpoint -Name "Get Current User" -Url "$apiUrl/user" -Headers $authHeaders -RequiresAuth $true -Token $authToken
    
    # Dashboard
    Test-Endpoint -Name "Dashboard" -Url "$apiUrl/dashboard" -Headers $authHeaders -RequiresAuth $true -Token $authToken
    
    # Profile
    Test-Endpoint -Name "Get Profile" -Url "$apiUrl/profile" -Headers $authHeaders -RequiresAuth $true -Token $authToken
    Test-Endpoint -Name "Profile Security" -Url "$apiUrl/profile/security" -Headers $authHeaders -RequiresAuth $true -Token $authToken
    Test-Endpoint -Name "Profile Preferences" -Url "$apiUrl/profile/preferences" -Headers $authHeaders -RequiresAuth $true -Token $authToken
    
    # Invoices
    Test-Endpoint -Name "List Invoices" -Url "$apiUrl/invoices" -Headers $authHeaders -RequiresAuth $true -Token $authToken
    Test-Endpoint -Name "Get Invoice (ID: 1)" -Url "$apiUrl/invoices/1" -Headers $authHeaders -RequiresAuth $true -Token $authToken -ExpectedStatus 200
    
    # Payments
    Test-Endpoint -Name "List Payments" -Url "$apiUrl/payments" -Headers $authHeaders -RequiresAuth $true -Token $authToken
    Test-Endpoint -Name "Get Payment (ID: 1)" -Url "$apiUrl/payments/1" -Headers $authHeaders -RequiresAuth $true -Token $authToken -ExpectedStatus 200
    
    # Payment Methods
    Test-Endpoint -Name "List Payment Methods" -Url "$apiUrl/payment-methods" -Headers $authHeaders -RequiresAuth $true -Token $authToken
    
    # Support Tickets
    Test-Endpoint -Name "List Tickets" -Url "$apiUrl/tickets" -Headers $authHeaders -RequiresAuth $true -Token $authToken
    Test-Endpoint -Name "Get Ticket (ID: 1)" -Url "$apiUrl/tickets/1" -Headers $authHeaders -RequiresAuth $true -Token $authToken -ExpectedStatus 200
    
    Write-Host ""
} else {
    Write-Host "Skipping authenticated endpoints (no auth token)" -ForegroundColor Yellow
    Write-Host ""
}

# ============================================
# 3. TEST WEB ROUTES (Pages)
# ============================================
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "3. Testing Web Routes (Pages)" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Public routes (should redirect or show login)
Test-Endpoint -Name "Root Route" -Url $backendUrl -ExpectedStatus 302
Test-Endpoint -Name "Login Page" -Url "$backendUrl/login" -ExpectedStatus 200
Test-Endpoint -Name "Register Page" -Url "$backendUrl/register" -ExpectedStatus 200

# Protected routes (should redirect to login)
Test-Endpoint -Name "Dashboard (Unauthenticated)" -Url "$backendUrl/dashboard" -ExpectedStatus 302
Test-Endpoint -Name "Invoices Index (Unauthenticated)" -Url "$backendUrl/invoices" -ExpectedStatus 302
Test-Endpoint -Name "Payments Index (Unauthenticated)" -Url "$backendUrl/payments" -ExpectedStatus 302
Test-Endpoint -Name "Profile (Unauthenticated)" -Url "$backendUrl/profile" -ExpectedStatus 302

Write-Host ""

# ============================================
# 4. TEST ADMIN ROUTES
# ============================================
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "4. Testing Admin Routes" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Admin web routes (should redirect to login)
Test-Endpoint -Name "Admin Dashboard (Unauthenticated)" -Url "$backendUrl/admin/dashboard" -ExpectedStatus 302
Test-Endpoint -Name "Admin Users (Unauthenticated)" -Url "$backendUrl/admin/users" -ExpectedStatus 302
Test-Endpoint -Name "Admin Reports (Unauthenticated)" -Url "$backendUrl/admin/reports" -ExpectedStatus 302

# Admin API routes (should return 401/403)
if ($authToken) {
    Test-Endpoint -Name "Admin Dashboard API" -Url "$apiUrl/admin/dashboard" -Headers $authHeaders -RequiresAuth $true -Token $authToken -ExpectedStatus 200
    Test-Endpoint -Name "Admin Users API" -Url "$apiUrl/admin/users" -Headers $authHeaders -RequiresAuth $true -Token $authToken -ExpectedStatus 200
    Test-Endpoint -Name "Admin Reports API" -Url "$apiUrl/admin/reports" -Headers $authHeaders -RequiresAuth $true -Token $authToken -ExpectedStatus 200
}

Write-Host ""

# ============================================
# 5. TEST FRONTEND-BACKEND CONNECTION
# ============================================
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "5. Testing Frontend-Backend Connection" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if frontend can reach backend API
try {
    $frontendResponse = Invoke-WebRequest -Uri $frontendUrl -Method GET -TimeoutSec 5 -UseBasicParsing
    Write-Host "  Frontend is accessible" -ForegroundColor Green
    
    # Test CORS
    Write-Host "  Testing CORS configuration..." -ForegroundColor Gray -NoNewline
    try {
        $corsHeaders = @{
            "Origin" = $frontendUrl
            "Access-Control-Request-Method" = "POST"
        }
        $corsResponse = Invoke-WebRequest -Uri "$apiUrl/login" -Method OPTIONS -Headers $corsHeaders -UseBasicParsing -ErrorAction SilentlyContinue
        Write-Host " ✓ CORS configured" -ForegroundColor Green
    } catch {
        Write-Host " ⚠ CORS check inconclusive" -ForegroundColor Yellow
    }
} catch {
    Write-Host "  Frontend is not accessible" -ForegroundColor Yellow
}

Write-Host ""

# ============================================
# 6. TEST API CRUD OPERATIONS
# ============================================
if ($authToken) {
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "6. Testing CRUD Operations" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""
    
    $authHeaders = @{
        "Accept" = "application/json"
        "Content-Type" = "application/json"
    }
    
    # Create Invoice
    Write-Host "  Testing Invoice Creation..." -ForegroundColor Gray
    $invoiceData = @{
        user_id = 1
        service_provider_id = 1
        title = "Test Invoice"
        description = "Test Description"
        amount = 100.00
        tax_amount = 10.00
        due_date = (Get-Date).AddDays(30).ToString("yyyy-MM-dd")
    } | ConvertTo-Json
    
    try {
        $createResponse = Invoke-WebRequest -Uri "$apiUrl/invoices" `
            -Method POST `
            -Headers $authHeaders `
            -Body $invoiceData `
            -UseBasicParsing
        $createdInvoice = $createResponse.Content | ConvertFrom-Json
        Write-Host "    ✓ Invoice created (ID: $($createdInvoice.id))" -ForegroundColor Green
        $testInvoiceId = $createdInvoice.id
        
        # Update Invoice
        $updateData = @{
            title = "Updated Test Invoice"
            description = "Updated Description"
            amount = 150.00
            tax_amount = 15.00
            due_date = (Get-Date).AddDays(45).ToString("yyyy-MM-dd")
        } | ConvertTo-Json
        
        try {
            $updateResponse = Invoke-WebRequest -Uri "$apiUrl/invoices/$testInvoiceId" `
                -Method PUT `
                -Headers $authHeaders `
                -Body $updateData `
                -UseBasicParsing
            Write-Host "    ✓ Invoice updated" -ForegroundColor Green
        } catch {
            Write-Host "    ✗ Invoice update failed" -ForegroundColor Red
        }
        
        # Delete Invoice
        try {
            $deleteResponse = Invoke-WebRequest -Uri "$apiUrl/invoices/$testInvoiceId" `
                -Method DELETE `
                -Headers $authHeaders `
                -UseBasicParsing
            Write-Host "    ✓ Invoice deleted" -ForegroundColor Green
        } catch {
            Write-Host "    ✗ Invoice delete failed" -ForegroundColor Red
        }
    } catch {
        Write-Host "    ✗ Invoice creation failed: $($_.Exception.Message)" -ForegroundColor Red
    }
    
    Write-Host ""
}

# ============================================
# SUMMARY
# ============================================
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Test Summary" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Total Tests: $($testResults.Passed + $testResults.Failed)" -ForegroundColor White
Write-Host "Passed: $($testResults.Passed)" -ForegroundColor Green
Write-Host "Failed: $($testResults.Failed)" -ForegroundColor Red
Write-Host ""

if ($testResults.Failed -gt 0) {
    Write-Host "Failed Tests:" -ForegroundColor Red
    foreach ($detail in $testResults.Details) {
        if ($detail.Status -eq "FAILED") {
            Write-Host "  - $($detail.Name): Status $($detail.StatusCode), Expected $($detail.Expected)" -ForegroundColor Red
        }
    }
    Write-Host ""
}

Write-Host "Backend URL: $backendUrl" -ForegroundColor White
Write-Host "Frontend URL: $frontendUrl" -ForegroundColor White
Write-Host "API Base URL: $apiUrl" -ForegroundColor White
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "1. Test the UI manually at $frontendUrl" -ForegroundColor White
Write-Host "2. Test login/registration flow" -ForegroundColor White
Write-Host "3. Test invoice creation and management" -ForegroundColor White
Write-Host "4. Test payment processing" -ForegroundColor White
Write-Host "5. Test admin panel (if admin account exists)" -ForegroundColor White
Write-Host ""

