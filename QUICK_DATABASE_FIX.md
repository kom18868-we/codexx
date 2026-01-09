# Quick Database Fix

## 🚀 Fastest Solution: Switch to SQLite

Your SQLite database file already exists! Just update your `.env` file:

### Step 1: Edit `.env` file

Find these lines and change them:

```env
# Change from:
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=ebill_payment_platform
DB_USERNAME=ebill_user
DB_PASSWORD=your_password

# To:
DB_CONNECTION=sqlite
DB_DATABASE=C:\Users\kom18\Downloads\ebill\ebill-payment-platform\database\database.sqlite
```

**Or use the automated script:**

```powershell
.\setup-database.ps1
```

### Step 2: Clear config cache

```bash
php artisan config:clear
```

### Step 3: Run migrations

```bash
php artisan migrate
```

### Step 4: Seed database (optional)

```bash
php artisan db:seed
```

---

## ✅ That's it! You're done!

The SQLite database file is already created at:
`database\database.sqlite`

No MySQL setup needed! 🎉

---

## Alternative: Fix MySQL Connection

If you want to use MySQL instead:

1. **Create the database in MySQL:**
   ```sql
   CREATE DATABASE ebill_payment_platform;
   ```

2. **Create the user (or use root):**
   ```sql
   CREATE USER 'ebill_user'@'localhost' IDENTIFIED BY 'your_password';
   GRANT ALL PRIVILEGES ON ebill_payment_platform.* TO 'ebill_user'@'localhost';
   FLUSH PRIVILEGES;
   ```

3. **Update `.env` with correct credentials:**
   ```env
   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=ebill_payment_platform
   DB_USERNAME=ebill_user
   DB_PASSWORD=your_actual_password
   ```

4. **Clear cache and migrate:**
   ```bash
   php artisan config:clear
   php artisan migrate
   ```

---

## Need Help?

See `DATABASE_SETUP.md` for detailed instructions.

