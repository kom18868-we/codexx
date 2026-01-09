# PowerShell script to fix permissions and clear cache

Write-Host "Fixing Invoice Creation Permissions..." -ForegroundColor Cyan
Write-Host ""

Write-Host "The InvoicePolicy has been updated to allow:" -ForegroundColor Yellow
Write-Host "  - Admins can create invoices" -ForegroundColor White
Write-Host "  - Service Providers can create invoices" -ForegroundColor White
Write-Host ""

Write-Host "To apply the fix, run these commands:" -ForegroundColor Green
Write-Host ""
Write-Host "1. Clear permission cache:" -ForegroundColor Cyan
Write-Host "   php artisan permission:cache-reset" -ForegroundColor White
Write-Host ""
Write-Host "2. (Optional) Re-seed permissions:" -ForegroundColor Cyan
Write-Host "   php artisan db:seed --class=RolePermissionSeeder" -ForegroundColor White
Write-Host ""
Write-Host "3. Clear all caches:" -ForegroundColor Cyan
Write-Host "   php artisan cache:clear" -ForegroundColor White
Write-Host "   php artisan config:clear" -ForegroundColor White
Write-Host ""

$run = Read-Host "Would you like to run these commands now? (y/n)"

if ($run -eq "y" -or $run -eq "Y") {
    Write-Host ""
    Write-Host "Running commands..." -ForegroundColor Yellow
    
    # Check if we're in the right directory
    if (-not (Test-Path "artisan")) {
        Write-Host "Error: Please run this from the ebill-payment-platform directory" -ForegroundColor Red
        exit 1
    }
    
    Write-Host "Clearing permission cache..." -ForegroundColor Cyan
    php artisan permission:cache-reset
    
    Write-Host "Clearing application cache..." -ForegroundColor Cyan
    php artisan cache:clear
    
    Write-Host "Clearing config cache..." -ForegroundColor Cyan
    php artisan config:clear
    
    Write-Host ""
    Write-Host "✓ Done! Try creating an invoice again." -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "Run the commands manually when ready." -ForegroundColor Yellow
}

