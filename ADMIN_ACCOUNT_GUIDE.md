# How to Activate an Admin Account

This guide explains multiple ways to create and activate admin accounts in the eBill Payment Platform.

---

## Method 1: Using the User Management UI (Recommended)

If you're already logged in as an admin:

1. **Navigate to User Management**
   - Go to: `http://localhost:8080/admin/users`
   - Or click "Users" in the admin sidebar

2. **Find the User**
   - Use the search bar to find the user by name or email
   - Or filter by role to find users with admin role

3. **Activate the Account**
   - Click the status toggle button (UserCheck/UserX icon) next to the user
   - This will toggle between active/inactive status
   - Active users can log in, inactive users cannot

4. **Assign Admin Role (if needed)**
   - Click the "Assign Role" button (Shield icon) next to the user
   - Select "admin" from the dropdown
   - Click "Assign"

---

## Method 2: Using Database Seeder (Initial Setup)

The default admin account is created automatically when you run the seeder:

```bash
php artisan db:seed
```

**Default Admin Credentials:**
- **Email**: `admin@ebill.com`
- **Password**: `password`
- **Status**: Active
- **Role**: Admin

To create additional admin accounts, edit `database/seeders/UserSeeder.php`:

```php
$admin = User::firstOrCreate(
    ['email' => 'newadmin@example.com'],
    [
        'name' => 'New Admin',
        'password' => Hash::make('password'),
        'is_active' => true,
        'email_verified_at' => now(),
    ]
);
if (!$admin->hasRole('admin')) {
    $admin->assignRole('admin');
}
```

Then run:
```bash
php artisan db:seed --class=UserSeeder
```

---

## Method 3: Using Laravel Tinker (Command Line)

This is useful for quick admin account creation/activation:

```bash
php artisan tinker
```

### Create a New Admin Account

```php
use App\Models\User;
use Illuminate\Support\Facades\Hash;

$admin = User::create([
    'name' => 'Admin Name',
    'email' => 'admin@example.com',
    'password' => Hash::make('your-secure-password'),
    'is_active' => true,
    'email_verified_at' => now(),
]);

$admin->assignRole('admin');
```

### Activate an Existing Admin Account

```php
use App\Models\User;

// Find the user
$user = User::where('email', 'admin@example.com')->first();

// Activate the account
$user->is_active = true;
$user->save();

// Ensure admin role is assigned
if (!$user->hasRole('admin')) {
    $user->assignRole('admin');
}
```

### Assign Admin Role to Existing User

```php
use App\Models\User;

$user = User::where('email', 'user@example.com')->first();
$user->assignRole('admin');
$user->is_active = true;
$user->save();
```

---

## Method 4: Direct Database Update (Advanced)

If you have direct database access:

### SQLite/MySQL/PostgreSQL

```sql
-- Activate user
UPDATE users 
SET is_active = 1 
WHERE email = 'admin@example.com';

-- Assign admin role (if using Spatie permissions)
-- First, get the role ID
SELECT id FROM roles WHERE name = 'admin';

-- Then assign it (replace ROLE_ID and USER_ID)
INSERT INTO model_has_roles (role_id, model_type, model_id)
VALUES (ROLE_ID, 'App\\Models\\User', USER_ID)
ON DUPLICATE KEY UPDATE role_id = ROLE_ID;
```

---

## Method 5: Via API (Programmatic)

If you need to activate accounts programmatically:

### Using cURL

```bash
# First, login as an admin to get a token
curl -X POST http://localhost:8000/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@ebill.com","password":"password"}'

# Then use the token to toggle user status
curl -X POST http://localhost:8000/api/admin/users/USER_ID/toggle-status \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json"
```

---

## Verification Steps

After activating an admin account, verify it works:

1. **Check Account Status**
   ```bash
   php artisan tinker
   ```
   ```php
   $user = User::where('email', 'admin@example.com')->first();
   echo "Active: " . ($user->is_active ? 'Yes' : 'No') . "\n";
   echo "Roles: " . $user->roles->pluck('name')->join(', ') . "\n";
   ```

2. **Test Login**
   - Go to: `http://localhost:8080/login`
   - Enter the admin email and password
   - You should be redirected to the admin dashboard

3. **Check Permissions**
   - After login, verify you can access:
     - Admin Dashboard (`/admin/dashboard`)
     - User Management (`/admin/users`)
     - Reports (`/admin/reports`)

---

## Troubleshooting

### Account is Active but Can't Log In

1. **Check Email Verification**
   ```php
   $user = User::where('email', 'admin@example.com')->first();
   $user->email_verified_at = now();
   $user->save();
   ```

2. **Check Role Assignment**
   ```php
   $user = User::where('email', 'admin@example.com')->first();
   if (!$user->hasRole('admin')) {
       $user->assignRole('admin');
   }
   ```

3. **Clear Cache**
   ```bash
   php artisan cache:clear
   php artisan config:clear
   php artisan route:clear
   ```

### Account Shows as Inactive in UI

- Refresh the page
- Check database directly: `SELECT is_active FROM users WHERE email = 'admin@example.com';`
- Update via tinker (see Method 3)

### Role Not Showing

```php
// Clear role cache
php artisan permission:cache-reset

// Reassign role
$user = User::where('email', 'admin@example.com')->first();
$user->syncRoles(['admin']);
```

---

## Quick Reference

### Default Admin Account
- **Email**: `admin@ebill.com`
- **Password**: `password`
- **Status**: Active (after seeding)

### Create Admin via Tinker (Quick)
```bash
php artisan tinker
```
```php
$admin = User::create([
    'name' => 'Admin',
    'email' => 'admin@test.com',
    'password' => Hash::make('password'),
    'is_active' => true,
    'email_verified_at' => now(),
]);
$admin->assignRole('admin');
```

### Activate Existing User
```bash
php artisan tinker
```
```php
$user = User::where('email', 'user@example.com')->first();
$user->is_active = true;
$user->save();
$user->assignRole('admin');
```

---

## Security Notes

⚠️ **Important Security Considerations:**

1. **Change Default Passwords**: Always change default passwords in production
2. **Use Strong Passwords**: Admin accounts should have strong, unique passwords
3. **Limit Admin Accounts**: Only create admin accounts for trusted users
4. **Regular Audits**: Periodically review admin accounts and their activity
5. **Two-Factor Authentication**: Consider enabling 2FA for admin accounts (if implemented)

---

## Need Help?

If you're having issues activating an admin account:

1. Check the Laravel logs: `storage/logs/laravel.log`
2. Verify database connection
3. Ensure roles and permissions are seeded: `php artisan db:seed --class=RolePermissionSeeder`
4. Check middleware and route permissions

