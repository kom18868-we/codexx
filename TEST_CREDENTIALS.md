# Test Credentials

## Default Test Users

After running `php artisan db:seed`, the following users are created:

### Admin User
- **Email**: `admin@ebill.com`
- **Password**: `password`
- **Role**: Admin
- **Permissions**: All permissions

### Customer Users
- **Email**: `customer1@example.com`
- **Password**: `password`
- **Role**: Customer

- **Email**: `customer2@example.com`
- **Password**: `password`
- **Role**: Customer

### Service Provider
- **Email**: `provider@example.com`
- **Password**: `password`
- **Role**: Service Provider

### Support Agent
- **Email**: `support@example.com`
- **Password**: `password`
- **Role**: Support Agent

---

## Quick Login Test

1. Go to: http://localhost:8080/login
2. Use any of the above credentials
3. All passwords are: `password`

---

## Create New Test User

```bash
php artisan tinker
```

```php
// Create Admin
$admin = \App\Models\User::create([
    'name' => 'Admin User',
    'email' => 'admin@test.com',
    'password' => bcrypt('password'),
]);
$admin->assignRole('admin');

// Create Customer
$customer = \App\Models\User::create([
    'name' => 'Test Customer',
    'email' => 'customer@test.com',
    'password' => bcrypt('password'),
]);
$customer->assignRole('customer');
```

---

## Reset Database

To reset and reseed:

```bash
php artisan migrate:fresh --seed
```

This will:
- Drop all tables
- Recreate all tables
- Seed with fresh data
- Create all test users

