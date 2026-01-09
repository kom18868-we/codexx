# PowerShell script to export database for XAMPP
# Run this script from the ebill-payment-platform directory

Write-Host "eBill Payment Platform - Database Export for XAMPP" -ForegroundColor Cyan
Write-Host "=================================================" -ForegroundColor Cyan
Write-Host ""

$dbPath = "database\database.sqlite"

if (-not (Test-Path $dbPath)) {
    Write-Host "Error: SQLite database not found at: $dbPath" -ForegroundColor Red
    exit 1
}

Write-Host "Database found. Please choose an export method:" -ForegroundColor Yellow
Write-Host ""
Write-Host "Method 1: Use Laravel Migrations (Recommended)" -ForegroundColor Green
Write-Host "  1. Update your .env file to use MySQL:"
Write-Host "     DB_CONNECTION=mysql"
Write-Host "     DB_HOST=127.0.0.1"
Write-Host "     DB_PORT=3306"
Write-Host "     DB_DATABASE=ebill_payment_platform"
Write-Host "     DB_USERNAME=root"
Write-Host "     DB_PASSWORD="
Write-Host ""
Write-Host "  2. Create database in phpMyAdmin:"
Write-Host "     - Open: http://localhost/phpmyadmin"
Write-Host "     - Create database: ebill_payment_platform"
Write-Host ""
Write-Host "  3. Run migrations:"
Write-Host "     php artisan migrate"
Write-Host ""
Write-Host "  4. (Optional) Run seeders:"
Write-Host "     php artisan db:seed"
Write-Host ""
Write-Host "Method 2: Manual Export via SQLite Browser" -ForegroundColor Green
Write-Host "  1. Download SQLite Browser: https://sqlitebrowser.org/"
Write-Host "  2. Open database: database\database.sqlite"
Write-Host "  3. Export > Database to SQL file"
Write-Host "  4. Choose MySQL format"
Write-Host "  5. Import into phpMyAdmin"
Write-Host ""
Write-Host "Method 3: Use PHP Export Script" -ForegroundColor Green
Write-Host "  Run: php export-to-mysql.php"
Write-Host ""

$choice = Read-Host "Would you like to run the PHP export script now? (y/n)"

if ($choice -eq "y" -or $choice -eq "Y") {
    if (Test-Path "export-to-mysql.php") {
        Write-Host "Running export script..." -ForegroundColor Yellow
        php export-to-mysql.php
    } else {
        Write-Host "Export script not found. Please use Method 1 or 2." -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Export guide saved to: EXPORT_DATABASE_XAMPP.md" -ForegroundColor Green

