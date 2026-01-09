# Debugging Frontend Registration

## Changes Made

1. **Enabled Sanctum Stateful Middleware** in `app/Http/Kernel.php`:
   - Uncommented `\Laravel\Sanctum\Http\Middleware\EnsureFrontendRequestsAreStateful::class`
   - This allows Sanctum to use cookies for authentication

2. **Updated Sanctum Stateful Domains** in `config/sanctum.php`:
   - Added `localhost:8080` and `127.0.0.1:8080` to stateful domains
   - This allows the frontend on port 8080 to use stateful authentication

3. **Frontend API Route**:
   - Changed from `${WEB_BASE_URL}/register` to `${API_BASE_URL}/register`
   - Now correctly calls `/api/register` endpoint

## Testing Steps

1. **Clear Laravel config cache**:
   ```powershell
   php artisan config:clear
   ```

2. **Restart Laravel server** (if running):
   ```powershell
   php artisan serve
   ```

3. **Open browser console** (F12) and check:
   - Network tab: Look for `/api/register` request
   - Console tab: Check for any JavaScript errors
   - Application tab: Check cookies and localStorage

4. **Try registering**:
   - Go to http://localhost:8080/register
   - Fill out the form
   - Submit and watch the network request

## Common Issues

### CORS Error
- Check `config/cors.php` - should include `http://localhost:8080`
- Verify `supports_credentials` is `true`

### CSRF Token Error
- Make sure CSRF cookie is fetched first from `/sanctum/csrf-cookie`
- Check that `EnsureFrontendRequestsAreStateful` middleware is enabled

### 419 Error (CSRF Token Mismatch)
- Verify Sanctum stateful domains include frontend URL
- Check that cookies are being sent (credentials: 'include')

### 500 Error
- Check `storage/logs/laravel.log` for detailed error
- Verify database connection
- Check if 'customer' role exists

## Network Request Should Look Like:

```
POST http://localhost:8000/api/register
Headers:
  Content-Type: application/json
  Accept: application/json
  Cookie: XSRF-TOKEN=...
Body:
  {
    "name": "Test User",
    "email": "test@example.com",
    "password": "Password123!",
    "password_confirmation": "Password123!"
  }
```

## Expected Response:

```json
{
  "user": {
    "id": 1,
    "name": "Test User",
    "email": "test@example.com",
    "roles": [{"id": 1, "name": "customer"}]
  },
  "token": "1|...",
  "message": "Registration successful"
}
```

