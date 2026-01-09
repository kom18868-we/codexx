# Payment Tracking Feature (FR40)

## Overview
The Payment Tracking feature allows users to track the status of their payments in real-time, providing a comprehensive view of payment progress, timeline, and history.

## Features

### 1. Payment Status Timeline
- **Visual Timeline**: Displays payment status changes in chronological order
- **Status Indicators**: 
  - ✅ Completed steps (green checkmark)
  - ⏳ Current step (spinning loader)
  - ⏰ Pending steps (clock icon)
- **Status Types**:
  - Created: Payment request initiated
  - Pending: Waiting for processing
  - Processing: Payment being processed
  - Completed: Payment successfully completed
  - Failed: Payment processing failed
  - Refunded: Payment has been refunded

### 2. Real-Time Updates
- **Auto-Refresh**: Automatically refreshes every 5 seconds for pending/processing payments
- **Manual Refresh**: Users can manually refresh the tracking page
- **Status Badge**: Shows current payment status with visual indicators

### 3. Payment Information
- **Payment Summary**: Displays amount, payment method, and creation date
- **Related Invoice**: Links to the associated invoice
- **Gateway Information**: Shows gateway transaction ID and processing details

### 4. Estimated Completion
- **Time Estimates**: Provides estimated completion time for processing payments
- **Visual Alerts**: Shows alerts for pending payments

### 5. Activity Logs
- **Payment History**: Tracks all payment-related activities
- **User Actions**: Records who performed actions and when

## API Endpoints

### Get Payment Tracking Information
```
GET /api/payments/{payment}/track
```

**Response:**
```json
{
  "payment": {
    "id": 1,
    "payment_reference": "PAY-20260107-000001",
    "status": "processing",
    "amount": 100.00,
    ...
  },
  "timeline": [
    {
      "status": "created",
      "label": "Payment Created",
      "description": "Payment request initiated",
      "timestamp": "2026-01-07T10:00:00Z",
      "completed": true
    },
    {
      "status": "processing",
      "label": "Processing",
      "description": "Payment is being processed",
      "timestamp": "2026-01-07T10:01:00Z",
      "completed": false,
      "current": true
    }
  ],
  "activity_logs": [...],
  "estimated_completion": "2026-01-07T10:06:00Z"
}
```

## Frontend Components

### PaymentTracking Page
- **Route**: `/payments/:id/track`
- **Features**:
  - Payment summary card
  - Status timeline visualization
  - Auto-refresh for pending/processing payments
  - Gateway information display
  - Estimated completion time

### Integration Points
- **PaymentList**: "Track Payment" button (MapPin icon) for each payment
- **PaymentDetail**: "Track Payment" button in action buttons section

## Usage

### For Users
1. Navigate to Payments page
2. Click the "Track Payment" icon (📍) next to any payment
3. View the payment status timeline
4. For pending/processing payments, the page auto-refreshes every 5 seconds

### For Developers
```typescript
// Get payment tracking information
const response = await paymentsApi.track(paymentId);

// Access timeline
const timeline = response.data.timeline;

// Check if auto-refresh is needed
const needsRefresh = payment.status === 'pending' || payment.status === 'processing';
```

## Status Flow

```
Created → Pending → Processing → Completed
                              ↓
                           Failed
                              ↓
                          Refunded
```

## Timeline Events

1. **Payment Created**: When payment is first created
2. **Status Changes**: Each status change (pending → processing → completed)
3. **Refunds**: Refund requests and completions
4. **Activity Logs**: All user actions related to the payment

## Auto-Refresh Behavior

- **Enabled For**: `pending` and `processing` statuses
- **Refresh Interval**: 5 seconds
- **Stops When**: Payment reaches `completed`, `failed`, or `refunded` status
- **Manual Override**: Users can manually refresh at any time

## Best Practices

1. **Monitor Processing Payments**: Use auto-refresh to track payments in real-time
2. **Check Timeline**: Review timeline to understand payment progress
3. **Gateway Information**: Use gateway transaction ID for support inquiries
4. **Activity Logs**: Review activity logs for audit purposes

## Future Enhancements

Potential improvements:
- WebSocket support for real-time updates
- Email/SMS notifications on status changes
- Payment status history export
- Custom status update intervals
- Payment tracking analytics
- Multi-payment tracking dashboard

