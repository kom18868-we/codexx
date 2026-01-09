# Test Login
Write-Host "Testing Login..." -ForegroundColor Cyan
Write-Host ""

$session = New-Object Microsoft.PowerShell.Commands.WebRequestSession

# Get CSRF cookie
Write-Host "1. Getting CSRF cookie..." -ForegroundColor Yellow
try {
    $csrfResponse = Invoke-WebRequest -Uri "http://localhost:8000/sanctum/csrf-cookie" -Method GET -WebSession $session -UseBasicParsing
    Write-Host "   CSRF cookie obtained" -ForegroundColor Green
} catch {
    Write-Host "   Failed to get CSRF cookie" -ForegroundColor Red
    exit 1
}

# Test login with admin account
Write-Host ""
Write-Host "2. Testing login with admin@ebill.com..." -ForegroundColor Yellow
$loginData = @{
    email = "admin@ebill.com"
    password = "password"
} | ConvertTo-Json

try {
    $loginResponse = Invoke-WebRequest -Uri "http://localhost:8000/api/login" `
        -Method POST `
        -ContentType "application/json" `
        -Body $loginData `
        -WebSession $session `
        -UseBasicParsing
    
    Write-Host "   Login successful!" -ForegroundColor Green
    Write-Host "   Status Code: $($loginResponse.StatusCode)" -ForegroundColor Gray
    
    $responseData = $loginResponse.Content | ConvertFrom-Json
    Write-Host "   User: $($responseData.user.name)" -ForegroundColor Gray
    Write-Host "   Email: $($responseData.user.email)" -ForegroundColor Gray
    if ($responseData.token) {
        Write-Host "   Token received: Yes" -ForegroundColor Gray
    }
} catch {
    Write-Host "   Login failed!" -ForegroundColor Red
    Write-Host "   Status Code: $($_.Exception.Response.StatusCode.value__)" -ForegroundColor Gray
    
    try {
        $errorStream = $_.Exception.Response.GetResponseStream()
        $reader = New-Object System.IO.StreamReader($errorStream)
        $errorBody = $reader.ReadToEnd()
        $errorData = $errorBody | ConvertFrom-Json
        
        Write-Host "   Error: $($errorData.message)" -ForegroundColor Red
        if ($errorData.errors) {
            Write-Host "   Details:" -ForegroundColor Yellow
            $errorData.errors.PSObject.Properties | ForEach-Object {
                Write-Host "     - $($_.Name): $($_.Value -join ', ')" -ForegroundColor Yellow
            }
        }
    } catch {
        Write-Host "   Raw Error: $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host ""

