# Duplicate Invoice Prevention Documentation

## Overview

The eBill system includes duplicate invoice prevention to avoid creating identical or very similar invoices. This feature helps maintain data integrity and prevents accidental duplicate billing.

## Features

### Duplicate Detection

The system checks for duplicates based on configurable criteria:
- **User ID** - Same customer
- **Service Provider ID** - Same service provider
- **Title** - Same invoice title
- **Total Amount** - Same total amount (with 0.01 tolerance for rounding)
- **Time Window** - Within a specified number of days (default: 30 days)

### Configuration

Duplicate prevention is configured in `config/invoices.php`:

```php
'duplicate_prevention_enabled' => true,
'duplicate_check_fields' => [
    'user_id',
    'service_provider_id',
    'title',
    'total_amount',
],
'duplicate_check_time_window' => 30, // days
```

### Environment Variables

You can configure duplicate prevention via `.env`:

```env
INVOICE_DUPLICATE_PREVENTION=true
INVOICE_DUPLICATE_TIME_WINDOW=30
```

## How It Works

### Detection Logic

1. **Before Creating Invoice**: System checks if a similar invoice exists
2. **Before Updating Invoice**: System checks if changes would create a duplicate (excluding current invoice)
3. **Matching Criteria**: All configured fields must match
4. **Time Window**: Only checks invoices within the configured time window
5. **Status Filter**: Cancelled invoices are excluded from duplicate checks

### Example

An invoice is considered a duplicate if:
- Same `user_id` (customer)
- Same `service_provider_id`
- Same `title`
- Same `total_amount` (within 0.01 tolerance)
- Created within the last 30 days (configurable)
- Status is not 'cancelled'

## Implementation

### Backend

**Invoice Model** (`app/Models/Invoice.php`):
- `findDuplicate(array $data, ?int $excludeId = null)` - Finds duplicate invoice
- `isDuplicate(array $data, ?int $excludeId = null)` - Checks if duplicate exists

**InvoiceController** (`app/Http/Controllers/InvoiceController.php`):
- Checks for duplicates before creating invoice
- Checks for duplicates before updating invoice
- Returns error with duplicate invoice information

**ServiceProviderIntegrationController**:
- Also checks for duplicates when creating invoices via API

### Frontend

**InvoiceCreate.tsx**:
- Displays duplicate error message
- Provides link to view existing duplicate invoice
- Shows toast notification with action button

**InvoiceEdit.tsx**:
- Handles duplicate errors when updating
- Provides link to view existing duplicate invoice

## Error Response

When a duplicate is detected, the API returns:

```json
{
  "message": "A similar invoice already exists.",
  "errors": {
    "general": ["A similar invoice already exists. Please review the existing invoice or modify the invoice details."],
    "duplicate_invoice_id": [123],
    "duplicate_invoice_number": ["INV-2024-000001"]
  }
}
```

## User Experience

### Creating Invoice

1. User fills out invoice form
2. Submits form
3. If duplicate detected:
   - Error message displayed
   - Toast notification with "View Invoice" button
   - User can click to view the existing invoice
   - User can modify details and try again

### Updating Invoice

1. User edits invoice
2. Submits changes
3. If changes would create duplicate:
   - Error message displayed
   - Link to existing duplicate invoice
   - User must modify details to make invoice unique

## Configuration Options

### Enable/Disable

To disable duplicate prevention:
```php
// config/invoices.php
'duplicate_prevention_enabled' => false,
```

Or via `.env`:
```env
INVOICE_DUPLICATE_PREVENTION=false
```

### Customize Check Fields

To change which fields are checked:
```php
// config/invoices.php
'duplicate_check_fields' => [
    'user_id',
    'service_provider_id',
    'title',
    // 'total_amount', // Remove if you don't want to check amount
    // 'description',  // Add if you want to check description
],
```

### Time Window

To change the time window:
```php
// config/invoices.php
'duplicate_check_time_window' => 60, // Check last 60 days
```

Or set to 0 to check all time:
```php
'duplicate_check_time_window' => 0, // Check all invoices
```

## Testing

### Manual Testing

1. Create an invoice with:
   - User ID: 1
   - Service Provider ID: 1
   - Title: "Monthly Service"
   - Amount: 100.00

2. Try to create another invoice with the same details
3. Should receive duplicate error

3. Modify one field (e.g., change title to "Monthly Service 2")
4. Should be able to create invoice

### Testing via API

```bash
# Create first invoice
curl -X POST http://localhost:8000/api/invoices \
  -H "Authorization: Bearer {token}" \
  -H "Content-Type: application/json" \
  -d '{
    "user_id": 1,
    "service_provider_id": 1,
    "title": "Monthly Service",
    "amount": 100.00,
    "due_date": "2024-02-01"
  }'

# Try to create duplicate (should fail)
curl -X POST http://localhost:8000/api/invoices \
  -H "Authorization: Bearer {token}" \
  -H "Content-Type: application/json" \
  -d '{
    "user_id": 1,
    "service_provider_id": 1,
    "title": "Monthly Service",
    "amount": 100.00,
    "due_date": "2024-02-15"
  }'
```

## Edge Cases

### Amount Tolerance

The system allows a 0.01 variance for amounts to account for rounding:
- Invoice with $100.00 matches $100.01
- Invoice with $100.00 matches $99.99

### Cancelled Invoices

Cancelled invoices are excluded from duplicate checks, allowing recreation of cancelled invoices.

### Paid Invoices

Paid invoices are included in duplicate checks by default. This prevents creating duplicate invoices even if the original was paid.

### Time Window

- If time window is 30 days, only invoices created in the last 30 days are checked
- If time window is 0, all invoices are checked
- If time window is null, time check is disabled

## Best Practices

1. **Configure Appropriately**: Adjust duplicate check fields based on your business needs
2. **Set Time Window**: Use a reasonable time window (e.g., 30 days) to avoid false positives
3. **User Communication**: Inform users about duplicate prevention in your documentation
4. **Error Messages**: Provide clear error messages with actionable information
5. **Testing**: Test duplicate prevention with various scenarios

## Troubleshooting

### False Positives

If legitimate invoices are being flagged as duplicates:
1. Review duplicate check fields in config
2. Adjust time window if needed
3. Consider removing fields that shouldn't be checked

### Duplicates Not Detected

If duplicates are not being detected:
1. Verify `duplicate_prevention_enabled` is true
2. Check that duplicate check fields are correct
3. Verify time window is appropriate
4. Check that invoice data matches all configured fields

### Performance

If duplicate checking is slow:
1. Add database indexes on checked fields
2. Reduce time window
3. Reduce number of duplicate check fields
4. Consider caching duplicate check results

## Future Enhancements

Potential improvements:
- Fuzzy matching for titles
- Configurable amount tolerance
- Per-service-provider duplicate rules
- Duplicate detection reports
- Bulk duplicate checking
- Machine learning for duplicate detection

