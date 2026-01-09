# Test User Registration
Write-Host "Testing User Registration..." -ForegroundColor Cyan
Write-Host ""

# Get CSRF cookie first
Write-Host "1. Getting CSRF cookie..." -ForegroundColor Yellow
try {
    $session = New-Object Microsoft.PowerShell.Commands.WebRequestSession
    $csrfResponse = Invoke-WebRequest -Uri "http://localhost:8000/sanctum/csrf-cookie" -Method GET -WebSession $session -UseBasicParsing
    Write-Host "   CSRF cookie obtained" -ForegroundColor Green
} catch {
    Write-Host "   Failed to get CSRF cookie: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Generate unique test user data
$timestamp = Get-Date -Format 'yyyyMMddHHmmss'
$testUser = @{
    name = "Test User $timestamp"
    email = "testuser$timestamp@example.com"
    password = "Password123!"
    password_confirmation = "Password123!"
} | ConvertTo-Json

Write-Host ""
Write-Host "2. Registering new user..." -ForegroundColor Yellow
$userData = $testUser | ConvertFrom-Json
Write-Host "   Name: $($userData.name)" -ForegroundColor Gray
Write-Host "   Email: $($userData.email)" -ForegroundColor Gray

try {
    $registerResponse = Invoke-WebRequest -Uri "http://localhost:8000/api/register" `
        -Method POST `
        -ContentType "application/json" `
        -Body $testUser `
        -WebSession $session `
        -UseBasicParsing
    
    Write-Host "   Registration successful!" -ForegroundColor Green
    Write-Host ""
    
    $responseData = $registerResponse.Content | ConvertFrom-Json
    
    Write-Host "Response Details:" -ForegroundColor Cyan
    Write-Host "   Status Code: $($registerResponse.StatusCode)" -ForegroundColor White
    Write-Host "   User ID: $($responseData.user.id)" -ForegroundColor White
    Write-Host "   User Name: $($responseData.user.name)" -ForegroundColor White
    Write-Host "   User Email: $($responseData.user.email)" -ForegroundColor White
    Write-Host "   Has Token: $(if ($responseData.token) { 'Yes' } else { 'No' })" -ForegroundColor White
    if ($responseData.user.roles) {
        $roleNames = $responseData.user.roles | ForEach-Object { $_.name }
        Write-Host "   Roles: $($roleNames -join ', ')" -ForegroundColor White
    }
    Write-Host ""
    
    if ($responseData.token) {
        $tokenPreview = $responseData.token.Substring(0, [Math]::Min(30, $responseData.token.Length))
        Write-Host "   Token (first 30 chars): $tokenPreview..." -ForegroundColor Gray
    }
    
    Write-Host ""
    Write-Host "User registration test PASSED" -ForegroundColor Green
    
} catch {
    Write-Host "   Registration failed!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Error Details:" -ForegroundColor Red
    Write-Host "   Status Code: $($_.Exception.Response.StatusCode.value__)" -ForegroundColor White
    
    try {
        $errorStream = $_.Exception.Response.GetResponseStream()
        $reader = New-Object System.IO.StreamReader($errorStream)
        $errorBody = $reader.ReadToEnd()
        $errorData = $errorBody | ConvertFrom-Json
        
        Write-Host "   Message: $($errorData.message)" -ForegroundColor White
        if ($errorData.errors) {
            Write-Host "   Errors:" -ForegroundColor White
            $errorData.errors.PSObject.Properties | ForEach-Object {
                Write-Host "     - $($_.Name): $($_.Value -join ', ')" -ForegroundColor Yellow
            }
        }
    } catch {
        Write-Host "   Raw Error: $($_.Exception.Message)" -ForegroundColor White
    }
    
    Write-Host ""
    Write-Host "User registration test FAILED" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host "1. Try logging in with the registered user" -ForegroundColor White
Write-Host "2. Test the frontend registration form at http://localhost:8080/register" -ForegroundColor White
Write-Host ""
