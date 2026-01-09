# Database Setup Guide

## Quick Fix: Use SQLite (Recommended for Development)

SQLite is the easiest option for development and is already configured for testing.

### Option 1: SQLite (Easiest)

1. **Update your `.env` file** (create it if it doesn't exist):

```env
DB_CONNECTION=sqlite
DB_DATABASE=C:\Users\kom18\Downloads\ebill\ebill-payment-platform\database\database.sqlite
```

2. **Create the SQLite database file**:

```bash
# Windows PowerShell
cd ebill-payment-platform
New-Item -ItemType File -Path "database\database.sqlite" -Force
```

Or manually create an empty file at: `database/database.sqlite`

3. **Run migrations**:

```bash
php artisan migrate
```

4. **Seed the database** (optional):

```bash
php artisan db:seed
```

---

## Option 2: MySQL Setup

If you prefer MySQL, follow these steps:

### Step 1: Create Database and User

Open MySQL command line or phpMyAdmin and run:

```sql
-- Create database
CREATE DATABASE ebill_payment_platform CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Create user (if it doesn't exist)
CREATE USER 'ebill_user'@'localhost' IDENTIFIED BY 'your_password_here';

-- Grant privileges
GRANT ALL PRIVILEGES ON ebill_payment_platform.* TO 'ebill_user'@'localhost';
FLUSH PRIVILEGES;
```

### Step 2: Update .env File

Create or update your `.env` file:

```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=ebill_payment_platform
DB_USERNAME=ebill_user
DB_PASSWORD=your_password_here
```

### Step 3: Run Migrations

```bash
php artisan migrate
```

### Step 4: Seed Database (Optional)

```bash
php artisan db:seed
```

---

## Option 3: Use Existing MySQL Credentials

If you already have MySQL set up with different credentials:

1. **Update `.env` file** with your existing MySQL credentials:

```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=your_database_name
DB_USERNAME=your_username
DB_PASSWORD=your_password
```

2. **Create the database** (if it doesn't exist):

```sql
CREATE DATABASE your_database_name CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

3. **Run migrations**:

```bash
php artisan migrate
```

---

## Quick Commands

### Check Current Database Configuration

```bash
php artisan config:show database
```

### Clear Configuration Cache

```bash
php artisan config:clear
```

### Test Database Connection

```bash
php artisan tinker
# Then run: DB::connection()->getPdo();
```

---

## Troubleshooting

### Error: Access Denied
- Check MySQL username and password in `.env`
- Verify MySQL user has proper privileges
- Try using `root` user for testing (not recommended for production)

### Error: Database doesn't exist
- Create the database first (see SQL commands above)
- Check database name matches in `.env`

### Error: SQLite file not found
- Create the database file manually
- Check file path in `.env` is correct
- Ensure `database` folder has write permissions

### Switch Between Databases

To switch from MySQL to SQLite (or vice versa):

1. Update `DB_CONNECTION` in `.env`
2. Clear config cache: `php artisan config:clear`
3. Run migrations: `php artisan migrate`

---

## Recommended Setup

**For Development**: Use SQLite (easiest, no setup required)
**For Production**: Use MySQL or PostgreSQL

---

## Next Steps After Database Setup

1. Run migrations: `php artisan migrate`
2. Seed database: `php artisan db:seed` (creates roles, permissions, sample data)
3. Create admin user: `php artisan tinker`
   ```php
   $user = \App\Models\User::create([
       'name' => 'Admin',
       'email' => 'admin@ebill.com',
       'password' => bcrypt('password'),
   ]);
   $user->assignRole('admin');
   ```

