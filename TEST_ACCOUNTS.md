# Test Accounts

## 🔑 All accounts use the same password: `password`

---

## Default Test Accounts

These accounts are created when you run `php artisan db:seed`.

### 👑 Admin Account
- **Email**: `admin@ebill.com`
- **Password**: `password`
- **Role**: Admin
- **Access**: Full system access
- **Can**: Manage users, view all invoices/payments, access admin dashboard, generate reports

---

### 🏢 Service Provider Account
- **Email**: `provider@example.com`
- **Password**: `password`
- **Role**: Service Provider
- **Access**: Can create and manage invoices for their service
- **Can**: Create invoices, view their invoices and payments, manage their service provider profile

---

### 👤 Customer Accounts

#### Customer 1 (Arabic)
- **Email**: `ahmed@example.com`
- **Password**: `password`
- **Role**: Customer
- **Language**: Arabic (ar)
- **Can**: View their invoices, make payments, download invoices, create support tickets

#### Customer 2 (English)
- **Email**: `sarah@example.com`
- **Password**: `password`
- **Role**: Customer
- **Language**: English (en)
- **Can**: View their invoices, make payments, download invoices, create support tickets

---

### 🎧 Support Agent Account
- **Email**: `support@ebill.com`
- **Password**: `password`
- **Role**: Support Agent
- **Access**: Can manage support tickets
- **Can**: View all tickets, assign tickets, respond to tickets, close tickets

---

## Quick Login

**Frontend**: http://localhost:8080/login  
**Backend**: http://localhost:8000/login

---

## Creating Additional Test Accounts

### Option 1: Via Seeder
Edit `database/seeders/UserSeeder.php` and add new users, then run:
```bash
php artisan db:seed --class=UserSeeder
```

### Option 2: Via Tinker
```bash
php artisan tinker
```
```php
$user = App\Models\User::create([
    'name' => 'Test User',
    'email' => 'test@example.com',
    'password' => Hash::make('password'),
    'is_active' => true,
    'email_verified_at' => now(),
]);
$user->assignRole('customer');
```

### Option 3: Via Frontend Registration
Use the registration form at http://localhost:8080/register  
New users are automatically assigned the 'customer' role.

---

## Resetting Test Data

To reset all test data (drops all tables and re-seeds):
```bash
php artisan migrate:fresh --seed
```

**Warning**: This will delete all existing data!

---

## Testing Different Roles

### Test Admin Features
1. Login as `admin@ebill.com`
2. Access admin dashboard
3. Manage users
4. View all invoices and payments
5. Generate reports

### Test Service Provider Features
1. Login as `provider@example.com`
2. Create invoices
3. View invoices and payments
4. Manage service provider profile

### Test Customer Features
1. Login as `ahmed@example.com` or `sarah@example.com`
2. View invoices
3. Make payments
4. Download invoices
5. Create support tickets

### Test Support Agent Features
1. Login as `support@ebill.com`
2. View all support tickets
3. Assign tickets to yourself
4. Respond to tickets
5. Close resolved tickets
