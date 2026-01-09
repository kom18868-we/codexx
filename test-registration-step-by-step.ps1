# Step-by-Step Registration Test
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Registration Step-by-Step Test" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Test Kernel.php Configuration
Write-Host "STEP 1: Testing Kernel.php Configuration" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray

$kernelContent = Get-Content "app\Http\Kernel.php" -Raw
if ($kernelContent -match "EnsureFrontendRequestsAreStateful") {
    if ($kernelContent -match "//.*EnsureFrontendRequestsAreStateful") {
        Write-Host "  ✗ Sanctum stateful middleware is COMMENTED OUT" -ForegroundColor Red
    } else {
        Write-Host "  ✓ Sanctum stateful middleware is ENABLED" -ForegroundColor Green
    }
} else {
    Write-Host "  ✗ Sanctum stateful middleware NOT FOUND" -ForegroundColor Red
}

Write-Host ""

# Step 2: Test Sanctum Configuration
Write-Host "STEP 2: Testing Sanctum Configuration" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray

$sanctumContent = Get-Content "config\sanctum.php" -Raw
if ($sanctumContent -match "localhost:8080") {
    Write-Host "  ✓ Frontend port 8080 is in stateful domains" -ForegroundColor Green
} else {
    Write-Host "  ✗ Frontend port 8080 is NOT in stateful domains" -ForegroundColor Red
}

if ($sanctumContent -match "127.0.0.1:8080") {
    Write-Host "  ✓ 127.0.0.1:8080 is in stateful domains" -ForegroundColor Green
} else {
    Write-Host "  ✗ 127.0.0.1:8080 is NOT in stateful domains" -ForegroundColor Red
}

Write-Host ""

# Step 3: Test Backend Server
Write-Host "STEP 3: Testing Backend Server" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray

try {
    $response = Invoke-WebRequest -Uri "http://localhost:8000" -Method GET -TimeoutSec 5 -UseBasicParsing
    Write-Host "  ✓ Backend server is running" -ForegroundColor Green
} catch {
    Write-Host "  ✗ Backend server is NOT running" -ForegroundColor Red
    Write-Host "    Start it with: php artisan serve" -ForegroundColor Yellow
    exit 1
}

Write-Host ""

# Step 4: Test CSRF Cookie Endpoint
Write-Host "STEP 4: Testing CSRF Cookie Endpoint" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray

$session = New-Object Microsoft.PowerShell.Commands.WebRequestSession
try {
    $csrfResponse = Invoke-WebRequest -Uri "http://localhost:8000/sanctum/csrf-cookie" `
        -Method GET `
        -WebSession $session `
        -UseBasicParsing
    
    Write-Host "  ✓ CSRF cookie endpoint is working" -ForegroundColor Green
    Write-Host "    Status: $($csrfResponse.StatusCode)" -ForegroundColor Gray
    
    # Check if cookies were set
    if ($session.Cookies.Count -gt 0) {
        Write-Host "  ✓ CSRF cookies received" -ForegroundColor Green
    } else {
        Write-Host "  ⚠ No cookies received (may be normal for API)" -ForegroundColor Yellow
    }
} catch {
    Write-Host "  ✗ CSRF cookie endpoint failed: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""

# Step 5: Test API Register Endpoint
Write-Host "STEP 5: Testing API Register Endpoint" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray

$timestamp = Get-Date -Format 'yyyyMMddHHmmss'
$testUser = @{
    name = "Test User $timestamp"
    email = "testuser$timestamp@example.com"
    password = "Password123!"
    password_confirmation = "Password123!"
} | ConvertTo-Json

Write-Host "  Test Data:" -ForegroundColor Gray
Write-Host "    Name: Test User $timestamp" -ForegroundColor Gray
Write-Host "    Email: testuser$timestamp@example.com" -ForegroundColor Gray
Write-Host ""

try {
    $registerResponse = Invoke-WebRequest -Uri "http://localhost:8000/api/register" `
        -Method POST `
        -ContentType "application/json" `
        -Body $testUser `
        -WebSession $session `
        -UseBasicParsing
    
    Write-Host "  ✓ Registration endpoint is working" -ForegroundColor Green
    Write-Host "    Status Code: $($registerResponse.StatusCode)" -ForegroundColor Gray
    
    $responseData = $registerResponse.Content | ConvertFrom-Json
    
    if ($responseData.user) {
        Write-Host "  ✓ User created successfully" -ForegroundColor Green
        Write-Host "    User ID: $($responseData.user.id)" -ForegroundColor Gray
        Write-Host "    User Email: $($responseData.user.email)" -ForegroundColor Gray
        if ($responseData.user.roles) {
            $roles = $responseData.user.roles | ForEach-Object { $_.name }
            Write-Host "    Roles: $($roles -join ', ')" -ForegroundColor Gray
        }
    }
    
    if ($responseData.token) {
        Write-Host "  ✓ Token generated successfully" -ForegroundColor Green
        $tokenPreview = $responseData.token.Substring(0, [Math]::Min(30, $responseData.token.Length))
        Write-Host "    Token: $tokenPreview..." -ForegroundColor Gray
    } else {
        Write-Host "  ⚠ No token in response" -ForegroundColor Yellow
    }
    
} catch {
    Write-Host "  ✗ Registration endpoint failed" -ForegroundColor Red
    Write-Host "    Status Code: $($_.Exception.Response.StatusCode.value__)" -ForegroundColor Gray
    
    try {
        $errorStream = $_.Exception.Response.GetResponseStream()
        $reader = New-Object System.IO.StreamReader($errorStream)
        $errorBody = $reader.ReadToEnd()
        $errorData = $errorBody | ConvertFrom-Json
        
        Write-Host "    Error Message: $($errorData.message)" -ForegroundColor Red
        if ($errorData.errors) {
            Write-Host "    Validation Errors:" -ForegroundColor Red
            $errorData.errors.PSObject.Properties | ForEach-Object {
                Write-Host "      - $($_.Name): $($_.Value -join ', ')" -ForegroundColor Yellow
            }
        }
    } catch {
        Write-Host "    Raw Error: $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host ""

# Step 6: Test Frontend Server
Write-Host "STEP 6: Testing Frontend Server" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray

try {
    $frontendResponse = Invoke-WebRequest -Uri "http://localhost:8080" -Method GET -TimeoutSec 5 -UseBasicParsing
    Write-Host "  ✓ Frontend server is running" -ForegroundColor Green
} catch {
    Write-Host "  ✗ Frontend server is NOT running" -ForegroundColor Red
    Write-Host "    Start it with: cd frontend; npm run dev" -ForegroundColor Yellow
}

Write-Host ""

# Step 7: Verify Frontend Code
Write-Host "STEP 7: Verifying Frontend Code" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray

$authTsContent = Get-Content "frontend\src\lib\api\auth.ts" -Raw
if ($authTsContent -match "API_BASE_URL.*register") {
    Write-Host "  ✓ Frontend uses API_BASE_URL for registration" -ForegroundColor Green
} else {
    Write-Host "  ✗ Frontend may not be using API_BASE_URL" -ForegroundColor Red
}

if ($authTsContent -match "sanctum/csrf-cookie") {
    Write-Host "  ✓ Frontend fetches CSRF cookie before registration" -ForegroundColor Green
} else {
    Write-Host "  ✗ Frontend does not fetch CSRF cookie" -ForegroundColor Red
}

Write-Host ""

# Summary
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Test Summary" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "1. If all tests pass, try registering via frontend UI" -ForegroundColor White
Write-Host "2. Open http://localhost:8080/register in browser" -ForegroundColor White
Write-Host "3. Open browser console (F12) to see detailed logs" -ForegroundColor White
Write-Host "4. Fill out the form and submit" -ForegroundColor White
Write-Host "5. Check console for 'Starting registration...' message" -ForegroundColor White
Write-Host ""

