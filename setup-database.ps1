# Database Setup Script for Windows PowerShell

Write-Host "=== eBill Payment Platform - Database Setup ===" -ForegroundColor Cyan
Write-Host ""

# Check if .env file exists
if (-not (Test-Path ".env")) {
    Write-Host "Creating .env file from .env.example..." -ForegroundColor Yellow
    if (Test-Path ".env.example") {
        Copy-Item ".env.example" ".env"
        Write-Host ".env file created!" -ForegroundColor Green
    } else {
        Write-Host "ERROR: .env.example not found!" -ForegroundColor Red
        exit 1
    }
}

Write-Host "Choose database type:" -ForegroundColor Cyan
Write-Host "1. SQLite (Recommended - Easiest, no setup required)"
Write-Host "2. MySQL (Requires MySQL server running)"
Write-Host ""
$choice = Read-Host "Enter choice (1 or 2)"

if ($choice -eq "1") {
    # SQLite Setup
    Write-Host ""
    Write-Host "Setting up SQLite..." -ForegroundColor Yellow
    
    # Get absolute path
    $currentPath = (Get-Location).Path
    $dbPath = Join-Path $currentPath "database\database.sqlite"
    
    # Create database file if it doesn't exist
    if (-not (Test-Path "database\database.sqlite")) {
        New-Item -ItemType File -Path "database\database.sqlite" -Force | Out-Null
        Write-Host "SQLite database file created at: $dbPath" -ForegroundColor Green
    } else {
        Write-Host "SQLite database file already exists" -ForegroundColor Green
    }
    
    # Update .env file
    $envContent = Get-Content ".env" -Raw
    $envContent = $envContent -replace "DB_CONNECTION=.*", "DB_CONNECTION=sqlite"
    $envContent = $envContent -replace "DB_DATABASE=.*", "DB_DATABASE=$dbPath"
    # Remove MySQL-specific lines if they exist
    $envContent = $envContent -replace "DB_HOST=.*`r?`n", ""
    $envContent = $envContent -replace "DB_PORT=.*`r?`n", ""
    $envContent = $envContent -replace "DB_USERNAME=.*`r?`n", ""
    $envContent = $envContent -replace "DB_PASSWORD=.*`r?`n", ""
    Set-Content ".env" $envContent
    
    Write-Host "Updated .env file for SQLite" -ForegroundColor Green
    
} elseif ($choice -eq "2") {
    # MySQL Setup
    Write-Host ""
    Write-Host "Setting up MySQL..." -ForegroundColor Yellow
    
    $dbHost = Read-Host "MySQL Host (default: 127.0.0.1)"
    if ([string]::IsNullOrWhiteSpace($dbHost)) { $dbHost = "127.0.0.1" }
    
    $dbPort = Read-Host "MySQL Port (default: 3306)"
    if ([string]::IsNullOrWhiteSpace($dbPort)) { $dbPort = "3306" }
    
    $dbName = Read-Host "Database Name (default: ebill_payment_platform)"
    if ([string]::IsNullOrWhiteSpace($dbName)) { $dbName = "ebill_payment_platform" }
    
    $dbUser = Read-Host "MySQL Username (default: root)"
    if ([string]::IsNullOrWhiteSpace($dbUser)) { $dbUser = "root" }
    
    $dbPass = Read-Host "MySQL Password" -AsSecureString
    $dbPassPlain = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($dbPass))
    
    # Update .env file
    $envContent = Get-Content ".env" -Raw
    $envContent = $envContent -replace "DB_CONNECTION=.*", "DB_CONNECTION=mysql"
    $envContent = $envContent -replace "DB_HOST=.*", "DB_HOST=$dbHost"
    if ($envContent -notmatch "DB_HOST=") {
        $envContent += "`nDB_HOST=$dbHost"
    }
    $envContent = $envContent -replace "DB_PORT=.*", "DB_PORT=$dbPort"
    if ($envContent -notmatch "DB_PORT=") {
        $envContent += "`nDB_PORT=$dbPort"
    }
    $envContent = $envContent -replace "DB_DATABASE=.*", "DB_DATABASE=$dbName"
    $envContent = $envContent -replace "DB_USERNAME=.*", "DB_USERNAME=$dbUser"
    if ($envContent -notmatch "DB_USERNAME=") {
        $envContent += "`nDB_USERNAME=$dbUser"
    }
    $envContent = $envContent -replace "DB_PASSWORD=.*", "DB_PASSWORD=$dbPassPlain"
    if ($envContent -notmatch "DB_PASSWORD=") {
        $envContent += "`nDB_PASSWORD=$dbPassPlain"
    }
    Set-Content ".env" $envContent
    
    Write-Host ""
    Write-Host "Updated .env file for MySQL" -ForegroundColor Green
    Write-Host "IMPORTANT: Make sure the database '$dbName' exists in MySQL!" -ForegroundColor Yellow
    Write-Host "You can create it with: CREATE DATABASE $dbName;" -ForegroundColor Yellow
} else {
    Write-Host "Invalid choice!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Clearing configuration cache..." -ForegroundColor Yellow
php artisan config:clear

Write-Host ""
Write-Host "=== Setup Complete ===" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Run: php artisan migrate"
Write-Host "2. Run: php artisan db:seed (optional)"
Write-Host ""

