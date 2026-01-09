# Invoice Archiving Feature (FR39)

## Overview
The invoice archiving feature automatically archives old invoices to keep the system organized and improve performance. Archived invoices are preserved for historical records but are excluded from default views.

## Features

### 1. Automatic Archiving
- **Scheduled Command**: `invoices:archive`
- **Schedule**: Runs weekly on Sundays at 2:00 AM
- **Default Settings**:
  - Archives invoices older than 365 days
  - Only archives invoices with status `paid` or `cancelled`
  - Excludes already archived invoices

### 2. Manual Archiving
- Users can manually archive individual invoices
- Available for invoices with status `paid` or `cancelled`
- Archive button appears in:
  - Invoice detail page
  - Invoice list actions

### 3. Unarchiving
- Users can unarchive invoices to restore them
- Unarchived invoices are restored to their previous status:
  - If `paid_date` exists → restored as `paid`
  - Otherwise → restored as `pending`

### 4. Filtering
- Archived invoices are excluded from default views
- Users can include archived invoices using:
  - "Include Archived" checkbox in invoice list
  - Status filter set to "archived"
  - `include_archived=1` query parameter

## Database Changes

### Migration: `add_archived_at_to_invoices_table`
- Added `archived_at` timestamp field
- Indexed for performance
- Nullable (only set when archived)

## API Endpoints

### Archive Invoice
```
POST /api/invoices/{invoice}/archive
```
- Archives a specific invoice
- Returns updated invoice data

### Unarchive Invoice
```
POST /api/invoices/{invoice}/unarchive
```
- Unarchives a specific invoice
- Returns updated invoice data

### Bulk Archive (Admin)
```
POST /api/invoices/archive
```
- Archives multiple invoices based on criteria
- Requires admin authorization

## Console Command

### Archive Invoices Command
```bash
php artisan invoices:archive [options]
```

**Options:**
- `--days=365` - Number of days after which to archive (default: 365)
- `--status=paid` - Only archive invoices with this status (paid, cancelled)
- `--dry-run` - Preview what would be archived without actually archiving

**Examples:**
```bash
# Archive invoices older than 1 year (default)
php artisan invoices:archive

# Archive invoices older than 6 months
php artisan invoices:archive --days=180

# Preview what would be archived
php artisan invoices:archive --dry-run

# Archive only paid invoices older than 2 years
php artisan invoices:archive --days=730 --status=paid
```

## Model Methods

### Invoice Model

#### `archive()`
Archives the invoice by setting status to `archived` and `archived_at` to current timestamp.

#### `unarchive()`
Unarchives the invoice, restoring it to previous status based on `paid_date`.

#### `getIsArchivedAttribute()`
Accessor to check if invoice is archived.

### Scopes

#### `scopeArchived($query)`
Filter query to only archived invoices.

#### `scopeNotArchived($query)`
Filter query to exclude archived invoices.

#### `scopeActive($query)`
Filter query to active (non-archived) invoices.

## Frontend Features

### Invoice List
- "Include Archived" checkbox to show/hide archived invoices
- "Archived" option in status filter
- Archive/Unarchive buttons in action menu
- Visual indicators for archived invoices

### Invoice Detail
- Archive button for paid/cancelled invoices
- Unarchive button for archived invoices
- Status badge shows "Archived" status

## Activity Logging
- All archive/unarchive actions are logged
- Log entries include:
  - Action type (`invoice_archived`, `invoice_unarchived`)
  - Invoice number
  - Timestamp
  - User who performed the action

## Configuration

### Scheduler Configuration
Located in `app/Console/Kernel.php`:
```php
$schedule->command('invoices:archive --days=365 --status=paid')
         ->weeklyOn(0, '02:00')
         ->name('archive-old-invoices')
         ->withoutOverlapping();
```

## Best Practices

1. **Regular Monitoring**: Review archived invoices periodically to ensure they're not needed
2. **Backup Before Archiving**: Ensure database backups are in place before bulk archiving
3. **Custom Retention**: Adjust the `--days` parameter based on your business needs
4. **Dry Run First**: Always use `--dry-run` before bulk archiving to preview changes
5. **Documentation**: Document your archiving policy for your team

## Troubleshooting

### Invoices Not Archiving
- Check if invoices meet criteria (age, status)
- Verify scheduler is running: `php artisan schedule:work`
- Check command logs: `php artisan invoices:archive --dry-run`

### Cannot Unarchive
- Ensure invoice status is `archived`
- Check user permissions
- Verify invoice exists and is not soft-deleted

### Archived Invoices Still Showing
- Check if `include_archived` filter is enabled
- Verify status filter is not set to "archived"
- Clear browser cache and reload

## Future Enhancements

Potential improvements:
- Configurable retention periods per invoice type
- Automatic deletion after extended archive period
- Archive reports and statistics
- Bulk unarchive functionality
- Archive export functionality

