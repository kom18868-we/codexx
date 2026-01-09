# Quick XAMPP Database Setup Guide

## Step-by-Step Instructions

### Step 1: Start XAMPP
1. Open XAMPP Control Panel
2. Click "Start" next to **MySQL**
3. Wait until it shows "Running" (green)

### Step 2: Create Database in phpMyAdmin
1. Open your browser
2. Go to: **http://localhost/phpmyadmin**
3. Click **"New"** in the left sidebar
4. Enter database name: **`ebill_payment_platform`**
5. Collation: Select **`utf8mb4_unicode_ci`**
6. Click **"Create"** button

### Step 3: Update .env File
1. Open `ebill-payment-platform/.env` file
2. Find these lines and update them:
   ```env
   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=ebill_payment_platform
   DB_USERNAME=root
   DB_PASSWORD=
   ```
3. Save the file

### Step 4: Test Connection
Run this command to test if everything is working:
```bash
cd ebill-payment-platform
php test-database-connection.php
```

This will show you:
- ✓ If connection works
- ✓ If database exists
- ✓ What tables are in the database

### Step 5: Run Migrations
If connection test passes, run:
```bash
php artisan migrate
```

This creates all the tables in your database.

### Step 6: (Optional) Import Existing Data
If you have data in SQLite that you want to import:
```bash
php export-to-mysql.php
```

Then import the generated SQL file in phpMyAdmin.

## Troubleshooting

### Database doesn't show in phpMyAdmin?
1. **Check MySQL is running** in XAMPP Control Panel
2. **Refresh phpMyAdmin** (F5)
3. **Check database name** - make sure it's exactly `ebill_payment_platform`
4. **Check .env file** - make sure `DB_DATABASE=ebill_payment_platform`

### Connection test fails?
1. Make sure MySQL is **running** in XAMPP
2. Check **DB_HOST** in .env (should be `127.0.0.1` or `localhost`)
3. Check **DB_PORT** (should be `3306`)
4. Check **DB_USERNAME** (usually `root`)
5. Check **DB_PASSWORD** (usually empty for XAMPP)

### "Access denied" error?
- XAMPP MySQL default password is usually **empty**
- If you set a password, update `DB_PASSWORD` in .env

### Tables not showing?
- Run: `php artisan migrate`
- Check if migrations ran successfully
- Look for error messages

## Verify It's Working

After setup, you should see:
- Database `ebill_payment_platform` in phpMyAdmin
- Tables like: `users`, `invoices`, `payments`, `refunds`, etc.
- Connection test script shows all tables

## Need Help?

Run the diagnostic script:
```bash
php test-database-connection.php
```

This will tell you exactly what's wrong!

