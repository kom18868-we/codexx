# Registration Step-by-Step Verification

## Step 1: Kernel.php Configuration ✅

**Location**: `app/Http/Kernel.php`

**Status**: ✅ CORRECT

```php
'api' => [
    \Laravel\Sanctum\Http\Middleware\EnsureFrontendRequestsAreStateful::class,  // ✅ ENABLED
    \Illuminate\Routing\Middleware\ThrottleRequests::class.':api',
    \Illuminate\Routing\Middleware\SubstituteBindings::class,
],
```

**What it does**: 
- Enables Sanctum to handle stateful requests (cookies) from the frontend
- Allows CSRF token validation for API routes
- Required for cookie-based authentication

---

## Step 2: Sanctum Configuration ✅

**Location**: `config/sanctum.php`

**Status**: ✅ CORRECT

```php
'stateful' => explode(',', env('SANCTUM_STATEFUL_DOMAINS', sprintf(
    '%s%s',
    'localhost,localhost:3000,localhost:8080,127.0.0.1,127.0.0.1:8000,127.0.0.1:8080,::1',
    Sanctum::currentApplicationUrlWithPort()
))),
```

**What it does**:
- Defines which domains can use stateful authentication
- ✅ `localhost:8080` is included (frontend port)
- ✅ `127.0.0.1:8080` is included (alternative frontend URL)

---

## Step 3: API Route ✅

**Location**: `routes/api.php`

**Status**: ✅ CORRECT

```php
// Public routes
Route::post('/register', [\App\Http\Controllers\Auth\RegisteredUserController::class, 'apiStore']);
```

**What it does**:
- Defines the API endpoint at `/api/register`
- Calls `apiStore` method which always returns JSON

---

## Step 4: Backend Controller ✅

**Location**: `app/Http/Controllers/Auth/RegisteredUserController.php`

**Status**: ✅ CORRECT

```php
public function apiStore(Request $request): JsonResponse
{
    // Force JSON response for API
    $request->headers->set('Accept', 'application/json');
    
    // Validation
    $request->validate([...]);
    
    // Create user
    $user = User::create([...]);
    
    // Assign customer role
    $user->assignRole('customer');
    
    // Login user
    Auth::login($user);
    
    // Create token
    $token = $user->createToken('api-token')->plainTextToken;
    
    // Return JSON response
    return response()->json([
        'user' => $user,
        'token' => $token,
        'message' => 'Registration successful',
    ], 201);
}
```

**What it does**:
- Validates input
- Creates user
- Assigns 'customer' role
- Logs in user
- Creates Sanctum token
- Returns JSON response

---

## Step 5: Frontend API Client ✅

**Location**: `frontend/src/lib/api/auth.ts`

**Status**: ✅ CORRECT

```typescript
async register(data: RegisterData): Promise<ApiResponse<AuthResponse>> {
  try {
    // Step 5.1: Get CSRF cookie
    const csrfResponse = await fetch(`${WEB_BASE_URL}/sanctum/csrf-cookie`, {
      method: 'GET',
      credentials: 'include',
    });
    
    // Step 5.2: Call API register endpoint
    const registerResponse = await fetch(`${API_BASE_URL}/register`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      credentials: 'include',
      body: JSON.stringify(data),
    });

    // Step 5.3: Parse response
    const response = await apiResponse<AuthResponse>(registerResponse);

    // Step 5.4: Store user and token
    if (response.data?.user) {
      localStorage.setItem('user', JSON.stringify(response.data.user));
      if (response.data.token) {
        apiClient.setToken(response.data.token);
      }
    }

    return response;
  } catch (error) {
    console.error('Registration API error:', error);
    throw error;
  }
}
```

**Flow**:
1. ✅ Fetches CSRF cookie from `/sanctum/csrf-cookie`
2. ✅ Calls `/api/register` with user data
3. ✅ Uses `credentials: 'include'` for cookies
4. ✅ Stores user and token in localStorage

---

## Step 6: Frontend Register Component ✅

**Location**: `frontend/src/pages/auth/Register.tsx`

**Status**: ✅ CORRECT

```typescript
const handleSubmit = async (e: React.FormEvent) => {
  e.preventDefault();
  
  // Step 6.1: Client-side validation
  if (password !== passwordConfirmation) {
    setError('Passwords do not match');
    return;
  }
  
  setLoading(true);
  
  try {
    // Step 6.2: Log start
    console.log('Starting registration...', { name, email });
    
    // Step 6.3: Call API
    const response = await authApi.register({
      name,
      email,
      password,
      password_confirmation: passwordConfirmation,
    });

    // Step 6.4: Log response
    console.log('Registration response:', response);

    // Step 6.5: Handle errors
    if (response.errors) {
      console.error('Registration errors:', response.errors);
      setErrors(response.errors);
      setError(response.message || 'Registration failed');
      setLoading(false);
      return;
    }

    // Step 6.6: Handle success
    if (response.data?.user) {
      console.log('Registration successful, redirecting...');
      navigate('/dashboard');
    } else {
      console.error('Registration failed: No user data in response');
      setError('Registration failed. Please try again.');
      setLoading(false);
    }
  } catch (err: any) {
    // Step 6.7: Handle exceptions
    console.error('Registration error:', err);
    const errorMessage = err?.message || err?.toString() || 'An error occurred.';
    setError(errorMessage);
    setLoading(false);
  }
};
```

**Flow**:
1. ✅ Validates passwords match
2. ✅ Logs start of registration
3. ✅ Calls `authApi.register()`
4. ✅ Logs response
5. ✅ Handles errors
6. ✅ Redirects on success

---

## Complete Registration Flow

```
┌─────────────────────────────────────────────────────────────┐
│ 1. User fills form and clicks "Create account"            │
└───────────────────────┬───────────────────────────────────┘
                        │
                        ▼
┌─────────────────────────────────────────────────────────────┐
│ 2. Frontend: handleSubmit()                                │
│    - Validates passwords match                             │
│    - Sets loading state                                     │
│    - Calls authApi.register()                               │
└───────────────────────┬───────────────────────────────────┘
                        │
                        ▼
┌─────────────────────────────────────────────────────────────┐
│ 3. Frontend: authApi.register()                            │
│    - Fetches CSRF cookie from /sanctum/csrf-cookie         │
│    - POST to /api/register with user data                  │
└───────────────────────┬───────────────────────────────────┘
                        │
                        ▼
┌─────────────────────────────────────────────────────────────┐
│ 4. Backend: Kernel.php                                     │
│    - EnsureFrontendRequestsAreStateful middleware          │
│    - Checks if request is from stateful domain              │
│    - Enables CSRF protection                                │
└───────────────────────┬───────────────────────────────────┘
                        │
                        ▼
┌─────────────────────────────────────────────────────────────┐
│ 5. Backend: RegisteredUserController@apiStore()           │
│    - Validates input                                        │
│    - Creates user                                           │
│    - Assigns 'customer' role                                │
│    - Logs in user                                           │
│    - Creates Sanctum token                                  │
│    - Returns JSON response                                  │
└───────────────────────┬───────────────────────────────────┘
                        │
                        ▼
┌─────────────────────────────────────────────────────────────┐
│ 6. Frontend: Receives response                             │
│    - Stores user in localStorage                            │
│    - Stores token in localStorage                            │
│    - Sets token in apiClient                                │
└───────────────────────┬───────────────────────────────────┘
                        │
                        ▼
┌─────────────────────────────────────────────────────────────┐
│ 7. Frontend: handleSubmit() continues                     │
│    - Checks for errors                                      │
│    - If success: navigate('/dashboard')                      │
│    - If error: display error message                        │
└─────────────────────────────────────────────────────────────┘
```

---

## Testing Checklist

- [x] Kernel.php has `EnsureFrontendRequestsAreStateful` enabled
- [x] Sanctum config includes `localhost:8080`
- [x] API route `/api/register` exists
- [x] Controller `apiStore` method returns JSON
- [x] Frontend calls `/api/register` (not `/register`)
- [x] Frontend fetches CSRF cookie first
- [x] Frontend uses `credentials: 'include'`
- [x] Frontend stores user and token
- [x] Frontend has error handling
- [x] Frontend has console logging

---

## Common Issues & Solutions

### Issue: 419 CSRF Token Mismatch
**Solution**: 
- Ensure `EnsureFrontendRequestsAreStateful` is enabled
- Verify frontend port is in Sanctum stateful domains
- Check that CSRF cookie is fetched before registration

### Issue: CORS Error
**Solution**:
- Check `config/cors.php` includes `http://localhost:8080`
- Verify `supports_credentials` is `true`

### Issue: 500 Internal Server Error
**Solution**:
- Check `storage/logs/laravel.log` for details
- Verify 'customer' role exists in database
- Run `php artisan config:clear`

### Issue: No Token in Response
**Solution**:
- Check if user was created successfully
- Verify Sanctum is properly installed
- Check database for personal_access_tokens table

---

## Manual Testing Steps

1. **Open browser console** (F12)
2. **Navigate to** http://localhost:8080/register
3. **Fill out form**:
   - Name: Test User
   - Email: test@example.com
   - Password: Password123!
   - Confirm: Password123!
4. **Click "Create account"**
5. **Watch console** for:
   - "Starting registration..."
   - "Registration response:"
   - Any errors
6. **Check Network tab** for:
   - `/sanctum/csrf-cookie` request (200 OK)
   - `/api/register` request (201 Created)
7. **Verify**:
   - User is redirected to dashboard
   - localStorage has 'user' and 'auth_token'

---

## All Components Verified ✅

All components are correctly configured. The registration flow should work end-to-end.

