# Frontend Registration Fix

## Issue
The frontend was calling the web route `/register` instead of the API route `/api/register`.

## Fix Applied
Changed `auth.ts` to use `${API_BASE_URL}/register` instead of `${WEB_BASE_URL}/register`.

## Testing Steps

1. Open http://localhost:8080/register in your browser
2. Fill out the registration form:
   - Name: Test User
   - Email: test@example.com
   - Password: Password123!
   - Confirm Password: Password123!
3. Click "Create account"
4. Check browser console (F12) for any errors
5. Should redirect to dashboard on success

## Expected Behavior
- Form submits to `/api/register`
- User is created with "customer" role
- Token is stored in localStorage
- User is redirected to dashboard

## If Still Not Working

Check:
1. Browser console for errors (F12)
2. Network tab to see the actual request/response
3. Backend logs: `storage/logs/laravel.log`
4. CORS configuration in `config/cors.php`

