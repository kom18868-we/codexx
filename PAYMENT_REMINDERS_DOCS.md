# Payment Reminders System Documentation

## Overview

The eBill system includes an automated payment reminder system that sends notifications to users before their invoices become due. The system supports multiple reminder intervals and respects user notification preferences.

## Features

### Reminder Types

1. **7 Days Before Due Date** - Sent 7 days before invoice due date
2. **3 Days Before Due Date** - Sent 3 days before invoice due date
3. **1 Day Before Due Date** - Sent 1 day before invoice due date
4. **Overdue Reminders** - Sent for invoices that are past their due date

### Notification Channels

- **Email Notifications** - Sent via email (if user has email reminders enabled)
- **In-App Notifications** - Stored in database for display in the application

### User Preferences

Users can configure their reminder preferences in:
- Settings → Preferences → Notifications
- Settings → Preferences (Email Reminders section)

Each reminder type can be individually enabled/disabled.

## Scheduled Tasks

The system uses Laravel's task scheduler to automatically send reminders. Tasks are configured in `app/Console/Kernel.php`:

### Schedule

- **7-Day Reminders**: Daily at 9:00 AM
- **3-Day Reminders**: Daily at 9:00 AM
- **1-Day Reminders**: Daily at 9:00 AM
- **Overdue Reminders**: Daily at 10:00 AM

### Running the Scheduler

To activate the scheduled tasks, you need to add a cron job:

```bash
* * * * * cd /path-to-your-project && php artisan schedule:run >> /dev/null 2>&1
```

Or for Windows (using Task Scheduler), run:
```bash
php artisan schedule:work
```

## Commands

### Send Payment Reminders

**Command**: `php artisan invoices:send-payment-reminders`

**Options**:
- `--days=7` - Send reminders for invoices due in 7 days
- `--days=3` - Send reminders for invoices due in 3 days
- `--days=1` - Send reminders for invoices due in 1 day

**Usage**:
```bash
# Send 7-day reminders
php artisan invoices:send-payment-reminders --days=7

# Send 3-day reminders
php artisan invoices:send-payment-reminders --days=3

# Send 1-day reminders
php artisan invoices:send-payment-reminders --days=1
```

**What it does**:
1. Finds all pending invoices due on the target date
2. Checks if user has reminders enabled for that interval
3. Checks if reminder was already sent (prevents duplicates)
4. Sends notification via email and/or database
5. Marks reminder as sent in invoice metadata

### Send Overdue Reminders

**Command**: `php artisan invoices:send-overdue-reminders`

**Usage**:
```bash
php artisan invoices:send-overdue-reminders
```

**What it does**:
1. Finds all pending invoices past their due date
2. Updates invoice status to 'overdue'
3. Checks if user has overdue reminders enabled
4. Sends notification via email and/or database
5. Dispatches webhook event for service providers

## Implementation Details

### Files

1. **Commands**:
   - `app/Console/Commands/SendPaymentReminders.php`
   - `app/Console/Commands/SendOverdueInvoiceReminders.php`

2. **Notifications**:
   - `app/Notifications/InvoicePaymentReminder.php`
   - `app/Notifications/InvoiceOverdue.php`

3. **Scheduler**:
   - `app/Console/Kernel.php`

4. **User Model**:
   - `app/Models/User.php` - Contains `reminderEnabled()` method

### Reminder Tracking

The system tracks which reminders have been sent using the invoice's `metadata` field:

```php
$metadata = [
    'reminder_sent_7_days' => '2024-01-15T09:00:00Z',
    'reminder_sent_3_days' => '2024-01-19T09:00:00Z',
    'reminder_sent_1_day' => '2024-01-21T09:00:00Z',
];
```

This prevents sending duplicate reminders if the command runs multiple times.

### User Preference Checks

Before sending a reminder, the system checks:

1. **Global Email Reminders**: `email_reminders_enabled` preference
2. **Specific Reminder Type**: `reminder_7_days`, `reminder_3_days`, `reminder_1_day`, or `reminder_overdue`

If either is disabled, the reminder is skipped (but database notifications may still be sent if enabled).

## Notification Content

### Payment Reminder Email

- Subject: "Payment Reminder - Invoice [NUMBER]"
- Content:
  - Greeting with user name
  - Days until due date
  - Invoice number, title, and amount
  - Due date
  - "Pay Now" button linking to invoice
  - Reminder about late fees

### Overdue Reminder Email

- Subject: "Invoice Overdue - [NUMBER]"
- Content:
  - Greeting with user name
  - Invoice is overdue notice
  - Invoice details
  - Urgent payment request
  - Link to pay invoice

## Testing

### Manual Testing

You can manually trigger reminders for testing:

```bash
# Test 7-day reminders
php artisan invoices:send-payment-reminders --days=7

# Test 3-day reminders
php artisan invoices:send-payment-reminders --days=3

# Test 1-day reminders
php artisan invoices:send-payment-reminders --days=1

# Test overdue reminders
php artisan invoices:send-overdue-reminders
```

### Creating Test Invoices

To test reminders, create invoices with due dates:
- 7 days from now (for 7-day reminder)
- 3 days from now (for 3-day reminder)
- 1 day from now (for 1-day reminder)
- Yesterday (for overdue reminder)

## Configuration

### User Preferences

Users can manage their reminder preferences through:
- Frontend: Settings → Preferences → Notifications
- API: `PUT /api/profile/preferences`

### Default Settings

By default, all reminders are enabled:
- `email_reminders_enabled`: true
- `reminder_7_days`: true
- `reminder_3_days`: true
- `reminder_1_day`: true
- `reminder_overdue`: true

### System Settings

Reminder schedule can be modified in `app/Console/Kernel.php`:
- Change times: Modify `->dailyAt('09:00')`
- Change frequency: Use `->hourly()`, `->twiceDaily()`, etc.
- Add more intervals: Add new scheduled commands

## Troubleshooting

### Reminders Not Sending

1. **Check Scheduler**: Ensure cron job is running
   ```bash
   php artisan schedule:list
   ```

2. **Check User Preferences**: Verify user has reminders enabled
   ```bash
   # Check user preferences in database
   SELECT preferences FROM users WHERE id = [USER_ID];
   ```

3. **Check Invoice Status**: Only pending invoices receive reminders
   ```bash
   # Check invoice status
   SELECT status FROM invoices WHERE id = [INVOICE_ID];
   ```

4. **Check Due Dates**: Verify invoice due dates are correct
   ```bash
   # Check invoices due in 7 days
   SELECT * FROM invoices 
   WHERE status = 'pending' 
   AND DATE(due_date) = DATE_ADD(CURDATE(), INTERVAL 7 DAY);
   ```

5. **Check Email Configuration**: Ensure mail is configured in `.env`
   ```env
   MAIL_MAILER=smtp
   MAIL_HOST=smtp.mailtrap.io
   MAIL_PORT=2525
   MAIL_USERNAME=your_username
   MAIL_PASSWORD=your_password
   ```

### Duplicate Reminders

The system prevents duplicates by checking invoice metadata. If you need to resend a reminder:

1. Clear the metadata entry:
   ```php
   $invoice = Invoice::find($id);
   $metadata = $invoice->metadata ?? [];
   unset($metadata['reminder_sent_7_days']);
   $invoice->update(['metadata' => $metadata]);
   ```

2. Or manually trigger the command again

## Best Practices

1. **Monitor Scheduler**: Regularly check that scheduled tasks are running
2. **Test Reminders**: Test each reminder type before going live
3. **User Communication**: Inform users about reminder preferences in settings
4. **Email Templates**: Customize email templates for your brand
5. **Logging**: Monitor logs for reminder sending failures

## Future Enhancements

Potential improvements:
- SMS reminders
- Push notifications
- Customizable reminder intervals
- Reminder frequency settings (daily, weekly)
- Reminder templates customization
- Reminder analytics and reporting

