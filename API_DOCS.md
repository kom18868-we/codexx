# API Documentation | توثيق واجهة برمجة التطبيقات

## نظرة عامة | Overview

توفر منصة دفع الفواتير الإلكترونية واجهة برمجة تطبيقات RESTful شاملة تتيح للمطورين التكامل مع النظام بسهولة.

The E-Bill Payment Platform provides a comprehensive RESTful API that allows developers to integrate with the system easily.

## المصادقة | Authentication

### Bearer Token Authentication
```http
Authorization: Bearer {your-api-token}
Content-Type: application/json
Accept: application/json
```

### الحصول على رمز الوصول | Getting Access Token
```http
POST /api/auth/login
Content-Type: application/json

{
    "email": "user@example.com",
    "password": "password"
}
```

**Response:**
```json
{
    "success": true,
    "data": {
        "token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9...",
        "token_type": "Bearer",
        "expires_in": 3600,
        "user": {
            "id": 1,
            "name": "Ahmed Al-Rashid",
            "email": "ahmed@example.com",
            "role": "customer"
        }
    }
}
```

## إدارة الفواتير | Invoice Management

### 1. الحصول على قائمة الفواتير | Get Invoices List
```http
GET /api/invoices
Authorization: Bearer {token}
```

**Query Parameters:**
- `page` (integer): رقم الصفحة | Page number
- `per_page` (integer): عدد العناصر في الصفحة | Items per page
- `status` (string): حالة الفاتورة | Invoice status (`pending`, `paid`, `overdue`, `cancelled`)
- `from_date` (date): من تاريخ | From date (YYYY-MM-DD)
- `to_date` (date): إلى تاريخ | To date (YYYY-MM-DD)
- `search` (string): البحث في العنوان أو الوصف | Search in title or description

**Response:**
```json
{
    "success": true,
    "data": {
        "invoices": [
            {
                "id": 1,
                "invoice_number": "INV-2025-001",
                "title": "فاتورة الكهرباء - يناير 2025",
                "description": "استهلاك الكهرباء للشهر الماضي",
                "amount": 450.00,
                "tax_amount": 67.50,
                "total_amount": 517.50,
                "status": "pending",
                "issue_date": "2025-01-20",
                "due_date": "2025-02-19",
                "service_provider": {
                    "id": 1,
                    "company_name": "شركة الكهرباء السعودية",
                    "phone": "+966112345678"
                },
                "created_at": "2025-01-20T10:30:00Z",
                "updated_at": "2025-01-20T10:30:00Z"
            }
        ],
        "pagination": {
            "current_page": 1,
            "per_page": 20,
            "total": 1,
            "last_page": 1
        }
    }
}
```

### 2. الحصول على فاتورة محددة | Get Specific Invoice
```http
GET /api/invoices/{id}
Authorization: Bearer {token}
```

**Response:**
```json
{
    "success": true,
    "data": {
        "invoice": {
            "id": 1,
            "invoice_number": "INV-2025-001",
            "title": "فاتورة الكهرباء - يناير 2025",
            "description": "استهلاك الكهرباء للشهر الماضي",
            "amount": 450.00,
            "tax_amount": 67.50,
            "total_amount": 517.50,
            "status": "pending",
            "issue_date": "2025-01-20",
            "due_date": "2025-02-19",
            "payment_method": null,
            "payment_reference": null,
            "paid_at": null,
            "notes": null,
            "service_provider": {
                "id": 1,
                "company_name": "شركة الكهرباء السعودية",
                "phone": "+966112345678",
                "address": "الرياض، المملكة العربية السعودية"
            },
            "payments": [],
            "created_at": "2025-01-20T10:30:00Z",
            "updated_at": "2025-01-20T10:30:00Z"
        }
    }
}
```

### 3. دفع فاتورة | Pay Invoice
```http
POST /api/invoices/{id}/pay
Authorization: Bearer {token}
Content-Type: application/json

{
    "payment_method_id": 1,
    "amount": 517.50
}
```

**Response:**
```json
{
    "success": true,
    "message": "Payment processed successfully",
    "data": {
        "payment": {
            "id": 1,
            "invoice_id": 1,
            "amount": 517.50,
            "currency": "SAR",
            "status": "completed",
            "transaction_id": "TXN-2025-001",
            "processed_at": "2025-01-20T11:00:00Z"
        },
        "invoice": {
            "id": 1,
            "status": "paid",
            "paid_at": "2025-01-20T11:00:00Z"
        }
    }
}
```

### 4. تحميل فاتورة PDF | Download Invoice PDF
```http
GET /api/invoices/{id}/download
Authorization: Bearer {token}
```

**Response:** PDF file download

## إدارة المدفوعات | Payment Management

### 1. الحصول على سجل المدفوعات | Get Payment History
```http
GET /api/payments
Authorization: Bearer {token}
```

**Query Parameters:**
- `page` (integer): رقم الصفحة | Page number
- `per_page` (integer): عدد العناصر في الصفحة | Items per page
- `status` (string): حالة المدفوعة | Payment status
- `from_date` (date): من تاريخ | From date
- `to_date` (date): إلى تاريخ | To date

**Response:**
```json
{
    "success": true,
    "data": {
        "payments": [
            {
                "id": 1,
                "invoice_id": 1,
                "amount": 517.50,
                "currency": "SAR",
                "status": "completed",
                "transaction_id": "TXN-2025-001",
                "processed_at": "2025-01-20T11:00:00Z",
                "invoice": {
                    "id": 1,
                    "invoice_number": "INV-2025-001",
                    "title": "فاتورة الكهرباء - يناير 2025"
                },
                "payment_method": {
                    "id": 1,
                    "type": "credit_card",
                    "last_four": "1234"
                }
            }
        ],
        "pagination": {
            "current_page": 1,
            "per_page": 20,
            "total": 1,
            "last_page": 1
        }
    }
}
```

### 2. الحصول على تفاصيل مدفوعة | Get Payment Details
```http
GET /api/payments/{id}
Authorization: Bearer {token}
```

## إدارة طرق الدفع | Payment Methods Management

### 1. الحصول على طرق الدفع | Get Payment Methods
```http
GET /api/payment-methods
Authorization: Bearer {token}
```

**Response:**
```json
{
    "success": true,
    "data": {
        "payment_methods": [
            {
                "id": 1,
                "type": "credit_card",
                "provider": "visa",
                "last_four": "1234",
                "expiry_month": 12,
                "expiry_year": 2026,
                "is_default": true,
                "is_active": true,
                "created_at": "2025-01-15T09:00:00Z"
            }
        ]
    }
}
```

### 2. إضافة طريقة دفع جديدة | Add Payment Method
```http
POST /api/payment-methods
Authorization: Bearer {token}
Content-Type: application/json

{
    "type": "credit_card",
    "provider": "visa",
    "card_number": "4111111111111111",
    "expiry_month": 12,
    "expiry_year": 2026,
    "cvv": "123",
    "cardholder_name": "Ahmed Al-Rashid",
    "is_default": false
}
```

### 3. حذف طريقة دفع | Delete Payment Method
```http
DELETE /api/payment-methods/{id}
Authorization: Bearer {token}
```

## إدارة الدعم الفني | Support Management

### 1. إنشاء تذكرة دعم | Create Support Ticket
```http
POST /api/support-tickets
Authorization: Bearer {token}
Content-Type: application/json

{
    "subject": "مشكلة في دفع الفاتورة",
    "description": "لا أستطيع دفع الفاتورة رقم INV-2025-001",
    "priority": "medium",
    "category": "payment"
}
```

**Response:**
```json
{
    "success": true,
    "message": "Support ticket created successfully",
    "data": {
        "ticket": {
            "id": 1,
            "ticket_number": "TKT-2025-001",
            "subject": "مشكلة في دفع الفاتورة",
            "description": "لا أستطيع دفع الفاتورة رقم INV-2025-001",
            "priority": "medium",
            "category": "payment",
            "status": "open",
            "created_at": "2025-01-20T12:00:00Z"
        }
    }
}
```

### 2. الحصول على تذاكر الدعم | Get Support Tickets
```http
GET /api/support-tickets
Authorization: Bearer {token}
```

### 3. إضافة رد على تذكرة | Reply to Ticket
```http
POST /api/support-tickets/{id}/replies
Authorization: Bearer {token}
Content-Type: application/json

{
    "message": "شكراً لتواصلكم. سنقوم بحل المشكلة قريباً."
}
```

## الإحصائيات | Statistics

### 1. إحصائيات المستخدم | User Statistics
```http
GET /api/dashboard/stats
Authorization: Bearer {token}
```

**Response:**
```json
{
    "success": true,
    "data": {
        "stats": {
            "total_invoices": 5,
            "pending_invoices": 2,
            "overdue_invoices": 0,
            "paid_invoices": 3,
            "total_paid": 1250.75,
            "pending_amount": 850.25
        },
        "recent_invoices": [
            {
                "id": 1,
                "invoice_number": "INV-2025-001",
                "title": "فاتورة الكهرباء - يناير 2025",
                "total_amount": 517.50,
                "status": "pending",
                "due_date": "2025-02-19"
            }
        ],
        "recent_payments": [
            {
                "id": 1,
                "amount": 517.50,
                "status": "completed",
                "processed_at": "2025-01-20T11:00:00Z",
                "invoice": {
                    "invoice_number": "INV-2025-001",
                    "title": "فاتورة الكهرباء - يناير 2025"
                }
            }
        ]
    }
}
```

## الإشعارات | Notifications

### 1. الحصول على الإشعارات | Get Notifications
```http
GET /api/notifications
Authorization: Bearer {token}
```

**Response:**
```json
{
    "success": true,
    "data": {
        "notifications": [
            {
                "id": "uuid-1",
                "type": "App\\Notifications\\InvoiceCreated",
                "data": {
                    "invoice_id": 1,
                    "invoice_number": "INV-2025-001",
                    "message": "تم إنشاء فاتورة جديدة"
                },
                "read_at": null,
                "created_at": "2025-01-20T10:30:00Z"
            }
        ],
        "unread_count": 3
    }
}
```

### 2. تمييز إشعار كمقروء | Mark Notification as Read
```http
POST /api/notifications/{id}/read
Authorization: Bearer {token}
```

## رموز الحالة | Status Codes

### حالات الفواتير | Invoice Statuses
- `pending`: معلقة | Pending
- `paid`: مدفوعة | Paid
- `overdue`: متأخرة | Overdue
- `cancelled`: ملغية | Cancelled

### حالات المدفوعات | Payment Statuses
- `pending`: معلقة | Pending
- `completed`: مكتملة | Completed
- `failed`: فاشلة | Failed
- `refunded`: مستردة | Refunded

### أولويات تذاكر الدعم | Support Ticket Priorities
- `low`: منخفضة | Low
- `medium`: متوسطة | Medium
- `high`: عالية | High
- `urgent`: عاجلة | Urgent

## معالجة الأخطاء | Error Handling

### رموز الاستجابة | Response Codes
- `200`: نجح الطلب | Success
- `201`: تم الإنشاء بنجاح | Created
- `400`: طلب خاطئ | Bad Request
- `401`: غير مصرح | Unauthorized
- `403`: ممنوع | Forbidden
- `404`: غير موجود | Not Found
- `422`: بيانات غير صحيحة | Validation Error
- `500`: خطأ في الخادم | Server Error

### تنسيق الأخطاء | Error Format
```json
{
    "success": false,
    "message": "Validation failed",
    "errors": {
        "email": ["The email field is required."],
        "password": ["The password must be at least 8 characters."]
    }
}
```

## حدود الاستخدام | Rate Limiting

- **العام | General**: 60 طلب في الدقيقة | 60 requests per minute
- **المصادقة | Authentication**: 5 محاولات في الدقيقة | 5 attempts per minute
- **المدفوعات | Payments**: 10 طلبات في الدقيقة | 10 requests per minute

## أمثلة التكامل | Integration Examples

### JavaScript/Node.js
```javascript
const axios = require('axios');

const api = axios.create({
    baseURL: 'https://your-domain.com/api',
    headers: {
        'Authorization': 'Bearer your-token-here',
        'Content-Type': 'application/json',
        'Accept': 'application/json'
    }
});

// الحصول على الفواتير
async function getInvoices() {
    try {
        const response = await api.get('/invoices');
        return response.data;
    } catch (error) {
        console.error('Error fetching invoices:', error.response.data);
    }
}

// دفع فاتورة
async function payInvoice(invoiceId, paymentMethodId, amount) {
    try {
        const response = await api.post(`/invoices/${invoiceId}/pay`, {
            payment_method_id: paymentMethodId,
            amount: amount
        });
        return response.data;
    } catch (error) {
        console.error('Error paying invoice:', error.response.data);
    }
}
```

### PHP/Laravel
```php
use Illuminate\Support\Facades\Http;

class EBillApiClient
{
    private $baseUrl;
    private $token;

    public function __construct($baseUrl, $token)
    {
        $this->baseUrl = $baseUrl;
        $this->token = $token;
    }

    public function getInvoices($params = [])
    {
        $response = Http::withToken($this->token)
            ->get($this->baseUrl . '/api/invoices', $params);

        return $response->json();
    }

    public function payInvoice($invoiceId, $paymentMethodId, $amount)
    {
        $response = Http::withToken($this->token)
            ->post($this->baseUrl . "/api/invoices/{$invoiceId}/pay", [
                'payment_method_id' => $paymentMethodId,
                'amount' => $amount
            ]);

        return $response->json();
    }
}
```

### Python
```python
import requests

class EBillApiClient:
    def __init__(self, base_url, token):
        self.base_url = base_url
        self.headers = {
            'Authorization': f'Bearer {token}',
            'Content-Type': 'application/json',
            'Accept': 'application/json'
        }

    def get_invoices(self, params=None):
        response = requests.get(
            f'{self.base_url}/api/invoices',
            headers=self.headers,
            params=params
        )
        return response.json()

    def pay_invoice(self, invoice_id, payment_method_id, amount):
        data = {
            'payment_method_id': payment_method_id,
            'amount': amount
        }
        response = requests.post(
            f'{self.base_url}/api/invoices/{invoice_id}/pay',
            headers=self.headers,
            json=data
        )
        return response.json()
```

## الدعم | Support

للحصول على المساعدة في استخدام API:
- البريد الإلكتروني: api-support@ebill-platform.com
- التوثيق التفاعلي: https://your-domain.com/api/docs
- GitHub Issues: https://github.com/your-repo/issues

---

© 2025 منصة دفع الفواتير الإلكترونية. جميع الحقوق محفوظة.

