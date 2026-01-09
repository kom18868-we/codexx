# Testing Guide - All Interfaces and Connections

This guide helps you test all interfaces and connections in the E-Bill Payment Platform.

## Prerequisites

1. **Backend Server Running**
   ```bash
   cd ebill-payment-platform
   php artisan serve
   ```
   Backend should be available at: http://localhost:8000

2. **Frontend Server Running** (Optional for API testing)
   ```bash
   cd frontend
   npm run dev
   ```
   Frontend should be available at: http://localhost:8080

## Test Accounts

Use these test accounts from the seeder:

- **Admin**: admin@example.com / password
- **Provider**: provider@example.com / password
- **Customer**: customer@example.com / password
- **Support**: support@example.com / password

## 1. Test Public API Endpoints

### CSRF Cookie
```bash
GET http://localhost:8000/api/sanctum/csrf-cookie
Expected: 200 OK
```

### Registration
```bash
POST http://localhost:8000/api/register
Content-Type: application/json

{
  "name": "Test User",
  "email": "test@example.com",
  "password": "Password123!",
  "password_confirmation": "Password123!"
}
Expected: 201 Created
```

### Login
```bash
POST http://localhost:8000/api/login
Content-Type: application/json

{
  "email": "customer@example.com",
  "password": "password"
}
Expected: 200 OK (returns token)
```

## 2. Test Authenticated API Endpoints

After obtaining a token from login, use it in the Authorization header:

```
Authorization: Bearer YOUR_TOKEN_HERE
```

### User Info
```bash
GET http://localhost:8000/api/user
Headers: Authorization: Bearer TOKEN
Expected: 200 OK
```

### Dashboard
```bash
GET http://localhost:8000/api/dashboard
Headers: Authorization: Bearer TOKEN
Expected: 200 OK
```

### Profile
```bash
GET http://localhost:8000/api/profile
GET http://localhost:8000/api/profile/security
GET http://localhost:8000/api/profile/preferences
Headers: Authorization: Bearer TOKEN
Expected: 200 OK
```

### Invoices
```bash
GET http://localhost:8000/api/invoices
GET http://localhost:8000/api/invoices/1
POST http://localhost:8000/api/invoices
PUT http://localhost:8000/api/invoices/1
DELETE http://localhost:8000/api/invoices/1
Headers: Authorization: Bearer TOKEN
```

### Payments
```bash
GET http://localhost:8000/api/payments
GET http://localhost:8000/api/payments/1
POST http://localhost:8000/api/payments
DELETE http://localhost:8000/api/payments/1
Headers: Authorization: Bearer TOKEN
```

### Payment Methods
```bash
GET http://localhost:8000/api/payment-methods
POST http://localhost:8000/api/payment-methods
PUT http://localhost:8000/api/payment-methods/1
DELETE http://localhost:8000/api/payment-methods/1
Headers: Authorization: Bearer TOKEN
```

### Support Tickets
```bash
GET http://localhost:8000/api/tickets
GET http://localhost:8000/api/tickets/1
POST http://localhost:8000/api/tickets
PUT http://localhost:8000/api/tickets/1
DELETE http://localhost:8000/api/tickets/1
Headers: Authorization: Bearer TOKEN
```

## 3. Test Web Routes (Pages)

### Public Routes
- `GET http://localhost:8000/` → Should redirect to dashboard (302)
- `GET http://localhost:8000/login` → Should show login page (200)
- `GET http://localhost:8000/register` → Should show register page (200)

### Protected Routes (Unauthenticated)
These should redirect to login (302):
- `GET http://localhost:8000/dashboard`
- `GET http://localhost:8000/invoices`
- `GET http://localhost:8000/payments`
- `GET http://localhost:8000/profile`
- `GET http://localhost:8000/tickets`

### Admin Routes (Unauthenticated)
These should redirect to login (302):
- `GET http://localhost:8000/admin/dashboard`
- `GET http://localhost:8000/admin/users`
- `GET http://localhost:8000/admin/reports`

## 4. Test Frontend-Backend Connection

1. **Open Frontend**: http://localhost:8080
2. **Test Registration**:
   - Go to Register page
   - Fill in form
   - Submit
   - Should redirect to dashboard or show success message

3. **Test Login**:
   - Go to Login page
   - Use test account credentials
   - Submit
   - Should redirect to dashboard

4. **Test Dashboard**:
   - After login, should see dashboard
   - Check if data loads correctly
   - Verify role-based content

5. **Test Invoice Management**:
   - Navigate to Invoices
   - Create new invoice
   - View invoice details
   - Edit invoice (if not paid)
   - Delete invoice (if allowed)

6. **Test Payment Processing**:
   - Navigate to Payments
   - Create new payment
   - View payment details
   - Download receipt

## 5. Test CRUD Operations

### Create Invoice
```bash
POST http://localhost:8000/api/invoices
Headers: 
  Authorization: Bearer TOKEN
  Content-Type: application/json

{
  "user_id": 1,
  "service_provider_id": 1,
  "title": "Test Invoice",
  "description": "Test Description",
  "amount": 100.00,
  "tax_amount": 10.00,
  "due_date": "2024-12-31"
}
Expected: 201 Created
```

### Update Invoice
```bash
PUT http://localhost:8000/api/invoices/1
Headers: 
  Authorization: Bearer TOKEN
  Content-Type: application/json

{
  "title": "Updated Invoice",
  "amount": 150.00,
  "tax_amount": 15.00,
  "due_date": "2024-12-31"
}
Expected: 200 OK
```

### Delete Invoice
```bash
DELETE http://localhost:8000/api/invoices/1
Headers: Authorization: Bearer TOKEN
Expected: 200 OK or 204 No Content
```

## 6. Test Error Handling

### Unauthorized Access
```bash
GET http://localhost:8000/api/invoices
(No Authorization header)
Expected: 401 Unauthorized
```

### Invalid Token
```bash
GET http://localhost:8000/api/invoices
Headers: Authorization: Bearer invalid_token
Expected: 401 Unauthorized
```

### Not Found
```bash
GET http://localhost:8000/api/invoices/99999
Headers: Authorization: Bearer TOKEN
Expected: 404 Not Found
```

### Validation Errors
```bash
POST http://localhost:8000/api/invoices
Headers: 
  Authorization: Bearer TOKEN
  Content-Type: application/json

{
  "title": ""
}
Expected: 422 Unprocessable Entity (with validation errors)
```

## 7. Test Role-Based Access

### Admin Routes
Login as admin and test:
- `GET http://localhost:8000/api/admin/dashboard`
- `GET http://localhost:8000/api/admin/users`
- `GET http://localhost:8000/api/admin/reports`

### Customer Routes
Login as customer and test:
- Should NOT access admin routes (403 Forbidden)
- Should access own invoices/payments

### Provider Routes
Login as provider and test:
- Should see provider dashboard
- Should access provider-specific data

## 8. Browser Testing Checklist

### Chrome DevTools Network Tab
1. Open DevTools (F12)
2. Go to Network tab
3. Test each action and verify:
   - Request URLs are correct
   - Request methods are correct
   - Headers include Authorization token
   - Responses have correct status codes
   - Response data is in correct format

### Console Tab
1. Check for JavaScript errors
2. Check for API errors
3. Verify token is stored correctly
4. Check CSRF token handling

## 9. Quick Test Script (PowerShell)

Run this in PowerShell:

```powershell
# Test Backend
$response = Invoke-WebRequest -Uri "http://localhost:8000" -UseBasicParsing
Write-Host "Backend Status: $($response.StatusCode)"

# Test CSRF Cookie
$response = Invoke-WebRequest -Uri "http://localhost:8000/api/sanctum/csrf-cookie" -UseBasicParsing
Write-Host "CSRF Cookie Status: $($response.StatusCode)"

# Test Login
$loginBody = @{
    email = "customer@example.com"
    password = "password"
} | ConvertTo-Json

$response = Invoke-WebRequest -Uri "http://localhost:8000/api/login" `
    -Method POST `
    -ContentType "application/json" `
    -Body $loginBody `
    -UseBasicParsing

$data = $response.Content | ConvertFrom-Json
Write-Host "Login Status: $($response.StatusCode)"
Write-Host "Token Received: $($data.token -ne $null)"
```

## 10. Common Issues and Solutions

### Issue: 419 CSRF Token Mismatch
**Solution**: Ensure CSRF cookie is fetched before making requests:
```javascript
await fetch('http://localhost:8000/sanctum/csrf-cookie', {
  credentials: 'include'
});
```

### Issue: 401 Unauthorized
**Solution**: 
- Check if token is included in Authorization header
- Verify token hasn't expired
- Re-login to get new token

### Issue: 403 Forbidden
**Solution**: 
- Check user role and permissions
- Verify user has required permissions for the action

### Issue: 500 Internal Server Error
**Solution**: 
- Check Laravel logs: `storage/logs/laravel.log`
- Verify database connection
- Check if all migrations are run

### Issue: CORS Errors
**Solution**: 
- Verify CORS config in `config/cors.php`
- Check `config/sanctum.php` for stateful domains
- Ensure frontend URL is in allowed origins

## Summary

After completing all tests, you should verify:
- ✅ All public endpoints are accessible
- ✅ Authentication works (login/register)
- ✅ Protected endpoints require authentication
- ✅ CRUD operations work correctly
- ✅ Role-based access control works
- ✅ Frontend can communicate with backend
- ✅ Error handling works correctly
- ✅ Web pages load correctly
- ✅ Forms submit and validate correctly
