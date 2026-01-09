# Frontend API Integration Setup Guide

## Overview

This guide explains how the React frontend is connected to the Laravel backend API.

## Architecture

- **Frontend**: React + TypeScript (Vite) running on `http://localhost:8080`
- **Backend**: Laravel API running on `http://localhost:8000`
- **Authentication**: Laravel Sanctum (token-based + session-based)
- **CORS**: Configured for cross-origin requests

## API Base URL

The API base URL is configured in `frontend/src/lib/api.ts`:

```typescript
const API_BASE_URL = import.meta.env.VITE_API_BASE_URL || 'http://localhost:8000/api';
```

Set `VITE_API_BASE_URL` in your `.env` file in the frontend folder.

## Authentication Flow

### 1. Login Process

```typescript
import { authApi } from '@/lib/api';

// Login
const response = await authApi.login({
  email: 'user@example.com',
  password: 'password'
});

if (response.data) {
  // User is logged in
  // Token is stored automatically
  // User data is in response.data.user
}
```

### 2. Token Management

- Tokens are stored in `localStorage` as `auth_token`
- User data is stored in `localStorage` as `user`
- The API client automatically includes the token in requests

### 3. Making Authenticated Requests

All API calls automatically include the authentication token:

```typescript
import { invoicesApi } from '@/lib/api';

// This request automatically includes the auth token
const response = await invoicesApi.getAll();
```

## API Structure

### Available API Modules

1. **Authentication** (`frontend/src/lib/api/auth.ts`)
   - `login()`
   - `register()`
   - `logout()`
   - `getCurrentUser()`
   - `forgotPassword()`
   - `resetPassword()`

2. **Invoices** (`frontend/src/lib/api/invoices.ts`)
   - `getAll(params?)`
   - `getById(id)`
   - `create(data)`
   - `update(id, data)`
   - `delete(id)`
   - `download(id)`
   - `markAsPaid(id)`
   - `archive()`

3. **Payments** (`frontend/src/lib/api/payments.ts`)
   - `getAll(params?)`
   - `getById(id)`
   - `create(data)`
   - `delete(id)`
   - `downloadReceipt(id)`

### API Response Format

All API responses follow this structure:

```typescript
interface ApiResponse<T> {
  data?: T;
  message?: string;
  errors?: Record<string, string[]>;
}
```

### Paginated Responses

List endpoints return paginated data:

```typescript
interface PaginatedResponse<T> {
  data: T[];
  current_page: number;
  last_page: number;
  per_page: number;
  total: number;
  from: number;
  to: number;
}
```

## Usage Examples

### Fetching Invoices

```typescript
import { invoicesApi } from '@/lib/api';

// Get all invoices
const response = await invoicesApi.getAll({
  page: 1,
  per_page: 15,
  status: 'pending',
  search: 'invoice number'
});

if (response.data) {
  const invoices = response.data.data; // Array of invoices
  const pagination = {
    current_page: response.data.current_page,
    last_page: response.data.last_page,
    total: response.data.total,
  };
}
```

### Creating an Invoice

```typescript
import { invoicesApi } from '@/lib/api';

const response = await invoicesApi.create({
  user_id: 1,
  service_provider_id: 1,
  title: 'Monthly Service',
  description: 'Service for January',
  amount: 1000.00,
  tax_amount: 100.00,
  due_date: '2024-02-01',
  issue_date: '2024-01-01',
  status: 'pending'
});

if (response.data) {
  // Invoice created successfully
  const invoice = response.data;
} else if (response.errors) {
  // Handle validation errors
  console.error(response.errors);
}
```

### Error Handling

```typescript
const response = await invoicesApi.create(data);

if (response.errors) {
  // Validation errors
  Object.entries(response.errors).forEach(([field, messages]) => {
    console.error(`${field}: ${messages.join(', ')}`);
  });
} else if (response.message) {
  // General error message
  console.error(response.message);
}
```

## Environment Setup

### Backend (.env)

```env
FRONTEND_URL=http://localhost:8080
SANCTUM_STATEFUL_DOMAINS=localhost:8080,127.0.0.1:8080
SESSION_DOMAIN=localhost
```

### Frontend (.env)

Create `frontend/.env`:

```env
VITE_API_BASE_URL=http://localhost:8000/api
VITE_APP_NAME=eBill Payment Platform
VITE_APP_URL=http://localhost:8080
```

## CORS Configuration

CORS is configured in `config/cors.php` to allow:
- `http://localhost:8080`
- `http://localhost:3000`
- `http://127.0.0.1:8080`

Credentials are enabled for Sanctum authentication.

## API Routes

All API routes are defined in `routes/api.php`:

- `/api/login` - POST - Login
- `/api/register` - POST - Register
- `/api/user` - GET - Get current user
- `/api/dashboard` - GET - Dashboard data
- `/api/invoices` - GET, POST - List/Create invoices
- `/api/invoices/{id}` - GET, PUT, DELETE - Invoice operations
- `/api/payments` - GET, POST - List/Create payments
- `/api/payment-methods` - GET, POST, PUT, DELETE - Payment methods
- `/api/tickets` - GET, POST - Support tickets
- `/api/admin/*` - Admin routes (require admin role)

## Next Steps

1. **Update AuthContext** to use real API instead of mock data
2. **Create remaining API modules**:
   - Payment Methods API
   - Support Tickets API
   - Admin APIs
   - Profile API
3. **Add React Query** for caching and state management
4. **Implement error boundaries** for better error handling
5. **Add loading states** for all API calls

## Testing API Connection

```typescript
// Test API connection
import { apiClient } from '@/lib/api';

const test = async () => {
  const response = await apiClient.get('/user');
  console.log('API Response:', response);
};
```

## Troubleshooting

### CORS Errors

If you see CORS errors:
1. Check `config/cors.php` has correct origins
2. Clear Laravel config cache: `php artisan config:clear`
3. Ensure `supports_credentials` is `true`

### Authentication Issues

1. Ensure CSRF cookie is fetched before login
2. Check token is stored in localStorage
3. Verify Sanctum middleware is applied
4. Check token is included in Authorization header

### 401 Unauthorized

1. Token may have expired - re-login
2. Check token format: `Bearer {token}`
3. Verify user has required permissions

## Additional Resources

- [Laravel Sanctum Documentation](https://laravel.com/docs/sanctum)
- [React Query Documentation](https://tanstack.com/query/latest)
- API Documentation: See `API_DOCS.md`

