# Export Database for XAMPP

This guide will help you export your SQLite database and import it into MySQL (XAMPP).

## Method 1: Using the Export Script (Recommended)

1. **Run the export script:**
   ```bash
   cd ebill-payment-platform
   php export-database-for-xampp.php
   ```

2. **This will create a file:** `database_export_for_xampp.sql`

3. **Import into XAMPP:**
   - Open phpMyAdmin: http://localhost/phpmyadmin
   - Create a new database (e.g., `ebill_payment_platform`)
   - Select the database
   - Click the "Import" tab
   - Choose the file `database_export_for_xampp.sql`
   - Click "Go" to import

## Method 2: Using Laravel Migrations (Recommended for Fresh Setup)

If you prefer to use migrations directly:

1. **Update your `.env` file** to use MySQL:
   ```env
   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=ebill_payment_platform
   DB_USERNAME=root
   DB_PASSWORD=
   ```

2. **Create the database in phpMyAdmin:**
   - Open phpMyAdmin
   - Create a new database named `ebill_payment_platform`

3. **Run migrations:**
   ```bash
   php artisan migrate
   ```

4. **Run seeders (optional):**
   ```bash
   php artisan db:seed
   ```

## Method 3: Export Existing Data from SQLite

If you have existing data in SQLite and want to import it:

### Option A: Using SQLite Browser

1. **Download SQLite Browser:** https://sqlitebrowser.org/
2. **Open your database:**
   - File: `database/database.sqlite`
3. **Export to SQL:**
   - Go to: File > Export > Database to SQL file
   - Choose MySQL format
   - Save the file
4. **Import to phpMyAdmin:**
   - Open phpMyAdmin
   - Select your database
   - Click "Import" tab
   - Choose the exported SQL file
   - Click "Go"

### Option B: Using PHP Export Script

1. **Run the export script:**
   ```bash
   cd ebill-payment-platform
   php export-to-mysql.php
   ```

2. **This creates:** `ebill_database_export.sql`

3. **Import to phpMyAdmin:**
   - Follow steps from Option A, step 4

## Method 4: Manual Export via SQLite Browser (Old Data)

1. **Install SQLite Browser** (if not already installed)

2. **Open your database:**
   - File: `database/database.sqlite`

3. **Export to SQL:**
   - Go to File > Export > Database to SQL file
   - Choose MySQL format
   - Save the file

4. **Import to phpMyAdmin:**
   - Follow steps from Method 1, step 3

## Important Notes

- Make sure XAMPP MySQL service is running
- The default MySQL username is `root` with no password
- If you have a password set, update the `.env` file accordingly
- After importing, update your Laravel `.env` file to use MySQL connection

## Troubleshooting

### If you get "Table already exists" error:
- Drop the existing tables in phpMyAdmin before importing
- Or use `DROP TABLE IF EXISTS` in the SQL file

### If foreign key constraints fail:
- Make sure to import tables in the correct order
- The export script handles this automatically

### If character encoding issues occur:
- Ensure the database uses `utf8mb4` charset
- The export script sets this automatically

