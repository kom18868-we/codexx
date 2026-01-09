# Fix "Cannot connect to server" Login Error

## The Problem
You're seeing: "Cannot connect to server. Please make sure: 1. Laravel backend is running..."

This means the **Laravel backend server is NOT running**.

## Quick Fix (3 Steps)

### Step 1: Open a Terminal
Open PowerShell or Command Prompt

### Step 2: Navigate to Project
```bash
cd ebill-payment-platform
```

### Step 3: Start Backend Server
```bash
php artisan serve
```

You should see:
```
INFO  Server running on [http://127.0.0.1:8000]
```

**Keep this terminal window open!** The server must stay running.

## Easy Way: Use the Helper Script

I've created a helper script for you:

### Option 1: Start Backend Only
```powershell
cd ebill-payment-platform
.\start-backend.ps1
```

### Option 2: Start Both Backend and Frontend
```powershell
cd ebill-payment-platform
.\start-all-servers.ps1
```

This opens separate windows for each server.

## Verify It's Working

1. **Check backend is running:**
   - Open: http://localhost:8000
   - You should see Laravel welcome page or JSON response

2. **Test connection:**
   - Open: http://localhost:8080/check-backend-connection.html
   - Click "Run Connection Tests"
   - All tests should pass ✅

3. **Try login again:**
   - Go to: http://localhost:8080/login
   - Login should work now!

## What You Need Running

For the React frontend to work, you need:

1. ✅ **Laravel Backend** (Port 8000)
   ```bash
   cd ebill-payment-platform
   php artisan serve
   ```

2. ✅ **React Frontend** (Port 8080)
   ```bash
   cd ebill-payment-platform/frontend
   npm run dev
   ```

## Troubleshooting

### "Port 8000 already in use"
- Another server is using port 8000
- Solution: Stop the other server or use a different port:
  ```bash
  php artisan serve --port=8001
  ```
  Then update frontend `.env` (if exists) to use port 8001

### "php: command not found"
- PHP is not installed or not in PATH
- Solution: Install PHP or add it to PATH

### Backend starts but still can't connect
1. Check firewall isn't blocking port 8000
2. Try: http://127.0.0.1:8000 instead of localhost
3. Check browser console for CORS errors
4. Verify `config/cors.php` allows `http://localhost:8080`

### Still having issues?
Run the diagnostic:
```powershell
.\check-backend-running.ps1
```

This will tell you exactly what's wrong!

## Summary

**The fix is simple:** Just run `php artisan serve` and keep it running!

The backend server must be running for the frontend to connect to it.

