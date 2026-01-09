# Partial Payments Feature (FR41)

## Overview
The Partial Payments feature allows users to pay invoices in multiple installments, providing flexibility for customers and better cash flow management.

## Features

### 1. Payment Type Selection
- **Full Payment**: Pay the entire remaining amount
- **Partial Payment**: Pay a specific amount less than the remaining balance
- **Validation**: Ensures partial payment amount doesn't exceed remaining balance

### 2. Payment Progress Tracking
- **Visual Progress Bar**: Shows percentage of invoice paid
- **Total Paid Display**: Displays cumulative amount paid
- **Remaining Amount**: Shows outstanding balance
- **Progress Percentage**: Calculated as (total_paid / total_amount) × 100

### 3. Payment History
- **Partial Payment Indicators**: Badges showing which payments are partial
- **Payment Details**: Shows payment method, date, and amount
- **Chronological Order**: Payments displayed in order of creation
- **Status Tracking**: Shows payment status (pending, completed, failed)

### 4. Invoice Status Management
- **Auto-Update**: Invoice status automatically updates to "paid" when fully paid
- **Remaining Balance**: Calculated dynamically based on completed payments
- **Multiple Payments**: Supports unlimited partial payments until fully paid

## Implementation Details

### Backend

#### Invoice Model
- `total_paid`: Accessor that sums all completed payments
- `remaining_amount`: Accessor that calculates `total_amount - total_paid`
- `payment_progress`: Calculated percentage of payment completion

#### Payment Model
- `payment_type`: Enum field ('full' or 'partial')
- `amount`: Payment amount
- Validation ensures amount doesn't exceed remaining balance

#### PaymentController
- Validates payment amount against remaining balance
- For full payments, automatically sets amount to remaining balance
- For partial payments, validates amount is less than or equal to remaining balance
- Updates invoice status when fully paid

### Frontend

#### PaymentCreate Component
- **Step 1**: Select invoice and payment type (full/partial)
- **Step 2**: Select payment method
- **Step 3**: Confirm payment details
- **Validation**: Real-time validation of partial payment amount
- **UI**: Shows remaining amount and already paid amount

#### InvoiceDetail Component
- **Payment Progress Card**: Visual progress bar and payment summary
- **Payment History**: Enhanced display with partial payment badges
- **Quick Actions**: "Make Another Payment" button for invoices with partial payments
- **Payment Indicators**: Shows which payments are partial vs full

#### PaymentList Component
- **Partial Badge**: Shows "Partial" label for partial payments
- **Payment Type Display**: Clear indication of payment type

## API Endpoints

### Create Payment
```
POST /api/payments
```

**Request Body:**
```json
{
  "invoice_id": 1,
  "payment_method_id": 1,
  "amount": 50.00,
  "payment_type": "partial"
}
```

**Validation:**
- `amount` must be > 0
- `amount` must be <= remaining_amount for partial payments
- `payment_type` must be 'full' or 'partial'

### Get Invoice Details
```
GET /api/invoices/{id}
```

**Response includes:**
```json
{
  "id": 1,
  "total_amount": 100.00,
  "total_paid": 50.00,
  "remaining_amount": 50.00,
  "payment_progress": 50.0,
  "payments": [...]
}
```

## Usage Examples

### Making a Partial Payment

1. Navigate to an unpaid invoice
2. Click "Pay Invoice" or "Make Another Payment"
3. Select "Pay partial amount"
4. Enter the desired payment amount
5. Select payment method
6. Confirm and submit

### Viewing Payment Progress

1. Open invoice detail page
2. View "Payment Progress" card (if partial payments exist)
3. See progress bar showing percentage paid
4. Review payment history with partial payment indicators

## Payment Flow

```
Invoice Created ($100)
    ↓
Partial Payment 1 ($30) → Remaining: $70
    ↓
Partial Payment 2 ($50) → Remaining: $20
    ↓
Partial Payment 3 ($20) → Remaining: $0 → Status: Paid
```

## Validation Rules

1. **Amount Validation**:
   - Must be greater than 0
   - For partial payments, must be <= remaining_amount
   - For full payments, automatically set to remaining_amount

2. **Invoice Status**:
   - Cannot pay if invoice is already fully paid
   - Cannot pay if invoice is cancelled
   - Can make partial payments on pending invoices

3. **Payment Method**:
   - Must be active
   - Must belong to the paying user

## UI Components

### Payment Progress Card
- Progress bar (0-100%)
- Total paid amount
- Remaining amount
- Partial payment indicator (if applicable)

### Payment History
- Payment reference
- Payment type badge (Partial/Full)
- Payment amount
- Payment date
- Payment method
- Payment status

### Payment Create Form
- Invoice selection
- Payment type radio buttons (Full/Partial)
- Amount input (for partial payments)
- Payment method selection
- Confirmation step

## Best Practices

1. **Clear Communication**: Always show remaining balance clearly
2. **Validation**: Prevent over-payment with real-time validation
3. **Progress Tracking**: Visual progress helps users understand payment status
4. **History**: Maintain clear payment history for audit purposes
5. **Flexibility**: Allow multiple partial payments until fully paid

## Future Enhancements

Potential improvements:
- Payment plans/schedules
- Minimum payment amounts
- Payment reminders for partial payments
- Automatic payment scheduling
- Payment installments with due dates
- Partial payment analytics

