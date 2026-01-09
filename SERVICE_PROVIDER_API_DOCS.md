# Service Provider Integration API Documentation

## Overview

The Service Provider Integration API allows service providers to integrate their systems with the eBill Payment Platform programmatically. This includes managing invoices, viewing statistics, configuring webhooks, and managing API keys.

## Authentication

All endpoints require authentication using Laravel Sanctum. Service providers must authenticate with their user credentials to receive a Bearer token.

### Getting an Access Token

```http
POST /api/login
Content-Type: application/json

{
    "email": "provider@example.com",
    "password": "password"
}
```

**Response:**
```json
{
    "user": {
        "id": 1,
        "name": "Service Provider Name",
        "email": "provider@example.com",
        "roles": [{"name": "service_provider"}]
    },
    "token": "1|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
    "message": "Login successful"
}
```

Use the token in subsequent requests:
```http
Authorization: Bearer {token}
```

## Base URL

All service provider endpoints are prefixed with `/api/provider`:

```
https://your-domain.com/api/provider
```

## Endpoints

### Profile Management

#### Get Service Provider Profile
```http
GET /api/provider/profile
Authorization: Bearer {token}
```

**Response:**
```json
{
    "service_provider": {
        "id": 1,
        "user_id": 1,
        "company_name": "Acme Services Inc.",
        "business_registration": "REG-12345",
        "tax_number": "TAX-67890",
        "description": "Service provider description",
        "website": "https://example.com",
        "phone": "+1234567890",
        "address": "123 Main St",
        "city": "New York",
        "country": "USA",
        "postal_code": "10001",
        "status": "active",
        "user": {
            "id": 1,
            "name": "Provider Name",
            "email": "provider@example.com"
        }
    }
}
```

#### Update Service Provider Profile
```http
PUT /api/provider/profile
Authorization: Bearer {token}
Content-Type: application/json

{
    "company_name": "Updated Company Name",
    "website": "https://updated.com",
    "phone": "+1234567890"
}
```

### Statistics

#### Get Service Provider Statistics
```http
GET /api/provider/statistics?date_from=2024-01-01&date_to=2024-01-31
Authorization: Bearer {token}
```

**Query Parameters:**
- `date_from` (optional): Start date (YYYY-MM-DD)
- `date_to` (optional): End date (YYYY-MM-DD)

**Response:**
```json
{
    "statistics": {
        "total_invoices": 150,
        "pending_invoices": 25,
        "paid_invoices": 120,
        "overdue_invoices": 5,
        "total_revenue": 50000.00,
        "period_revenue": 15000.00,
        "period_invoices": 45,
        "average_invoice_amount": 333.33
    },
    "period": {
        "from": "2024-01-01",
        "to": "2024-01-31"
    }
}
```

### Invoice Management

#### Get Invoices
```http
GET /api/provider/invoices?status=pending&per_page=20&page=1
Authorization: Bearer {token}
```

**Query Parameters:**
- `status` (optional): Filter by status (`pending`, `paid`, `overdue`, `cancelled`)
- `customer_id` (optional): Filter by customer ID
- `date_from` (optional): Filter from date
- `date_to` (optional): Filter to date
- `search` (optional): Search in invoice number, title, or description
- `per_page` (optional): Items per page (default: 20)
- `page` (optional): Page number (default: 1)

**Response:**
```json
{
    "invoices": {
        "data": [
            {
                "id": 1,
                "invoice_number": "INV-2024-0001",
                "title": "Monthly Service",
                "amount": 1000.00,
                "tax_amount": 100.00,
                "total_amount": 1100.00,
                "status": "pending",
                "due_date": "2024-02-15",
                "user": {
                    "id": 5,
                    "name": "Customer Name",
                    "email": "customer@example.com"
                }
            }
        ],
        "current_page": 1,
        "last_page": 5,
        "total": 100
    }
}
```

#### Create Invoice
```http
POST /api/provider/invoices
Authorization: Bearer {token}
Content-Type: application/json

{
    "user_id": 5,
    "title": "Monthly Service Fee",
    "description": "Service fee for January 2024",
    "amount": 1000.00,
    "tax_amount": 100.00,
    "due_date": "2024-02-15",
    "issue_date": "2024-01-15"
}
```

**Response:**
```json
{
    "message": "Invoice created successfully",
    "invoice": {
        "id": 1,
        "invoice_number": "INV-2024-0001",
        "title": "Monthly Service Fee",
        "amount": 1000.00,
        "tax_amount": 100.00,
        "total_amount": 1100.00,
        "status": "pending",
        "due_date": "2024-02-15",
        "issue_date": "2024-01-15"
    }
}
```

### Customer Management

#### Get Customers
```http
GET /api/provider/customers
Authorization: Bearer {token}
```

**Response:**
```json
{
    "customers": [
        {
            "id": 5,
            "name": "Customer Name",
            "email": "customer@example.com",
            "phone": "+1234567890",
            "is_active": true
        }
    ]
}
```

### API Key Management

#### Get API Keys
```http
GET /api/provider/api-keys
Authorization: Bearer {token}
```

**Response:**
```json
{
    "api_keys": [
        {
            "id": "uuid-here",
            "name": "Production API Key",
            "created_at": "2024-01-15T10:00:00Z",
            "last_used_at": "2024-01-20T15:30:00Z"
        }
    ]
}
```

#### Generate API Key
```http
POST /api/provider/api-keys
Authorization: Bearer {token}
Content-Type: application/json

{
    "name": "Production API Key"
}
```

**Response:**
```json
{
    "message": "API key generated successfully",
    "api_key": {
        "id": "uuid-here",
        "name": "Production API Key",
        "key": "sp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
        "created_at": "2024-01-15T10:00:00Z"
    },
    "warning": "Please save this API key. It will not be shown again."
}
```

**Note:** The full API key is only shown once. Store it securely.

#### Revoke API Key
```http
DELETE /api/provider/api-keys/{keyId}
Authorization: Bearer {token}
```

### Webhook Configuration

#### Get Webhooks
```http
GET /api/provider/webhooks
Authorization: Bearer {token}
```

**Response:**
```json
{
    "webhooks": [
        {
            "id": "uuid-here",
            "url": "https://example.com/webhook",
            "events": ["invoice.created", "invoice.paid"],
            "active": true,
            "created_at": "2024-01-15T10:00:00Z"
        }
    ]
}
```

#### Configure Webhook
```http
POST /api/provider/webhooks
Authorization: Bearer {token}
Content-Type: application/json

{
    "url": "https://example.com/webhook",
    "events": [
        "invoice.created",
        "invoice.paid",
        "invoice.overdue",
        "invoice.cancelled",
        "payment.completed"
    ],
    "secret": "your-webhook-secret"
}
```

**Available Events:**
- `invoice.created` - When a new invoice is created
- `invoice.paid` - When an invoice is marked as paid
- `invoice.overdue` - When an invoice becomes overdue
- `invoice.cancelled` - When an invoice is cancelled
- `payment.completed` - When a payment is completed

**Response:**
```json
{
    "message": "Webhook configured successfully",
    "webhook": {
        "id": "uuid-here",
        "url": "https://example.com/webhook",
        "events": ["invoice.created", "invoice.paid"],
        "active": true
    }
}
```

#### Delete Webhook
```http
DELETE /api/provider/webhooks/{webhookId}
Authorization: Bearer {token}
```

## Webhook Payloads

When configured events occur, webhooks are sent to your configured URL with the following payloads:

### Invoice Created
```json
{
    "event": "invoice.created",
    "invoice": {
        "id": 1,
        "invoice_number": "INV-2024-0001",
        "title": "Monthly Service",
        "amount": 1000.00,
        "tax_amount": 100.00,
        "total_amount": 1100.00,
        "status": "pending",
        "due_date": "2024-02-15T00:00:00Z",
        "issue_date": "2024-01-15T00:00:00Z",
        "customer": {
            "id": 5,
            "name": "Customer Name",
            "email": "customer@example.com"
        }
    },
    "timestamp": "2024-01-15T10:00:00Z"
}
```

### Invoice Paid
```json
{
    "event": "invoice.paid",
    "invoice": {
        "id": 1,
        "invoice_number": "INV-2024-0001",
        "title": "Monthly Service",
        "amount": 1000.00,
        "tax_amount": 100.00,
        "total_amount": 1100.00,
        "status": "paid",
        "due_date": "2024-02-15T00:00:00Z",
        "issue_date": "2024-01-15T00:00:00Z",
        "customer": {
            "id": 5,
            "name": "Customer Name",
            "email": "customer@example.com"
        }
    },
    "timestamp": "2024-01-20T15:30:00Z"
}
```

### Payment Completed
```json
{
    "event": "payment.completed",
    "payment": {
        "id": 1,
        "reference": "PAY-2024-0001",
        "amount": 1100.00,
        "status": "completed",
        "method": "credit_card",
        "created_at": "2024-01-20T15:30:00Z"
    },
    "invoice": {
        "id": 1,
        "invoice_number": "INV-2024-0001",
        "title": "Monthly Service",
        "total_amount": 1100.00
    },
    "timestamp": "2024-01-20T15:30:00Z"
}
```

### Webhook Security

Webhooks include an `X-Webhook-Signature` header for verification:

```http
X-Webhook-Signature: sha256=xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

Verify the signature using HMAC SHA256:
```php
$signature = hash_hmac('sha256', json_encode($payload), $secret);
if ($signature === $receivedSignature) {
    // Webhook is valid
}
```

## Error Responses

All errors follow this format:

```json
{
    "message": "Error message",
    "errors": {
        "field_name": ["Error message for field"]
    }
}
```

**HTTP Status Codes:**
- `200` - Success
- `201` - Created
- `400` - Bad Request
- `401` - Unauthorized
- `403` - Forbidden
- `404` - Not Found
- `422` - Validation Error
- `500` - Server Error

## Rate Limiting

API requests are rate-limited to prevent abuse. Current limits:
- 60 requests per minute per user
- 1000 requests per hour per user

Rate limit headers are included in responses:
```http
X-RateLimit-Limit: 60
X-RateLimit-Remaining: 59
X-RateLimit-Reset: 1640000000
```

## Best Practices

1. **Store API keys securely** - Never commit API keys to version control
2. **Use HTTPS** - Always use HTTPS for webhook URLs
3. **Verify webhook signatures** - Always verify webhook signatures to ensure authenticity
4. **Handle errors gracefully** - Implement retry logic for failed webhook deliveries
5. **Monitor webhook delivery** - Track webhook delivery status and handle failures
6. **Use pagination** - Always use pagination for list endpoints to avoid large responses
7. **Cache when appropriate** - Cache statistics and customer data to reduce API calls

## Support

For API support, contact:
- Email: api-support@example.com
- Documentation: https://docs.example.com/api

