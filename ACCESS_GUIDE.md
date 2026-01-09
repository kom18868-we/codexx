# How to Access Your Application

## Understanding the Setup

You have **two separate applications** running:

1. **Laravel Backend** (Blade templates) - Port 8000
2. **React Frontend** (Separate app) - Port 8080

## The Vite Message You're Seeing

The message you're seeing is from **Laravel's Vite dev server**. This is normal and expected. This Vite server is used internally by Laravel to compile CSS/JS for Blade templates. You should **NOT** access it directly.

## How to Access Each Part

### 1. Laravel Backend (Blade Templates)

**Start the server:**
```bash
cd ebill-payment-platform
php artisan serve
```

**Access at:**
- http://localhost:8000

This serves:
- Login page: http://localhost:8000/login
- Register page: http://localhost:8000/register
- Dashboard: http://localhost:8000/dashboard (after login)
- All Blade template pages

**Note:** Laravel's Vite dev server (the one showing the message) runs automatically when you run `php artisan serve` if you have `npm run dev` running in the root directory. This is for compiling assets, not for direct access.

### 2. React Frontend (Separate Application)

**Start the server:**
```bash
cd frontend
npm run dev
```

**Access at:**
- http://localhost:8080

This serves:
- React application
- Login page: http://localhost:8080/login
- Register page: http://localhost:8080/register
- Dashboard: http://localhost:8080/dashboard (after login)
- All React components

## Running Both Servers

You need **both servers running** for full functionality:

### Terminal 1 - Laravel Backend:
```bash
cd ebill-payment-platform
php artisan serve
```

### Terminal 2 - Laravel Vite (for Blade assets):
```bash
cd ebill-payment-platform
npm run dev
```

### Terminal 3 - React Frontend:
```bash
cd frontend
npm run dev
```

## Which One Should You Use?

### Use Laravel Backend (Port 8000) if:
- You want to test Blade templates
- You want to test the traditional Laravel web interface
- You're testing backend functionality directly

### Use React Frontend (Port 8080) if:
- You want to test the modern React UI
- You're testing the full frontend-backend integration
- You want the SPA (Single Page Application) experience

## Quick Start Commands

### Option 1: Test Laravel Backend Only
```bash
# Terminal 1
cd ebill-payment-platform
php artisan serve

# Terminal 2 (for asset compilation)
cd ebill-payment-platform
npm run dev
```

Then access: **http://localhost:8000**

### Option 2: Test React Frontend (Recommended)
```bash
# Terminal 1 - Backend API
cd ebill-payment-platform
php artisan serve

# Terminal 2 - React Frontend
cd frontend
npm run dev
```

Then access: **http://localhost:8080**

### Option 3: Full Setup (All Servers)
```bash
# Terminal 1 - Laravel Backend
cd ebill-payment-platform
php artisan serve

# Terminal 2 - Laravel Vite (for Blade assets)
cd ebill-payment-platform
npm run dev

# Terminal 3 - React Frontend
cd frontend
npm run dev
```

## Test Accounts

Use these accounts to test:

- **Admin**: admin@example.com / password
- **Customer**: customer@example.com / password
- **Provider**: provider@example.com / password
- **Support**: support@example.com / password

## Troubleshooting

### "Vite development server" message
- **This is normal!** Don't access the Vite dev server directly
- Access Laravel at http://localhost:8000 instead
- Or access React frontend at http://localhost:8080

### Port already in use
- Laravel backend: Change port with `php artisan serve --port=8001`
- React frontend: Change port in `frontend/vite.config.ts`

### Assets not loading
- Make sure `npm run dev` is running in the `ebill-payment-platform` directory
- Clear cache: `php artisan cache:clear`

## Summary

- **Laravel Backend**: http://localhost:8000 (Blade templates)
- **React Frontend**: http://localhost:8080 (Modern UI)
- **Vite Dev Server**: Internal use only (don't access directly)

Choose which interface you want to test and start the appropriate servers!

