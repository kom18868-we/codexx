# التوثيق التقني | Technical Documentation

## هيكل قاعدة البيانات | Database Structure

### جداول النظام | System Tables

#### جدول المستخدمين | Users Table
```sql
users
├── id (Primary Key)
├── name (VARCHAR)
├── email (VARCHAR, Unique)
├── email_verified_at (TIMESTAMP)
├── password (VARCHAR)
├── phone (VARCHAR)
├── address (TEXT)
├── preferred_language (ENUM: en, ar)
├── two_factor_enabled (BOOLEAN)
├── two_factor_secret (VARCHAR)
├── last_login_at (TIMESTAMP)
├── status (ENUM: active, inactive, suspended)
├── remember_token (VARCHAR)
├── created_at (TIMESTAMP)
├── updated_at (TIMESTAMP)
└── deleted_at (TIMESTAMP)
```

#### جدول الفواتير | Invoices Table
```sql
invoices
├── id (Primary Key)
├── invoice_number (VARCHAR, Unique)
├── user_id (Foreign Key → users.id)
├── service_provider_id (Foreign Key → service_providers.id)
├── title (VARCHAR)
├── description (TEXT)
├── amount (DECIMAL)
├── tax_amount (DECIMAL)
├── total_amount (DECIMAL)
├── issue_date (DATE)
├── due_date (DATE)
├── status (ENUM: pending, paid, overdue, cancelled)
├── payment_method (VARCHAR)
├── payment_reference (VARCHAR)
├── paid_at (TIMESTAMP)
├── notes (TEXT)
├── created_at (TIMESTAMP)
├── updated_at (TIMESTAMP)
└── deleted_at (TIMESTAMP)
```

#### جدول مقدمي الخدمات | Service Providers Table
```sql
service_providers
├── id (Primary Key)
├── user_id (Foreign Key → users.id)
├── company_name (VARCHAR)
├── business_registration (VARCHAR)
├── tax_number (VARCHAR)
├── description (TEXT)
├── website (VARCHAR)
├── phone (VARCHAR)
├── address (TEXT)
├── city (VARCHAR)
├── country (VARCHAR)
├── postal_code (VARCHAR)
├── status (ENUM: active, inactive, suspended)
├── settings (JSON)
├── created_at (TIMESTAMP)
└── updated_at (TIMESTAMP)
```

#### جدول المدفوعات | Payments Table
```sql
payments
├── id (Primary Key)
├── invoice_id (Foreign Key → invoices.id)
├── user_id (Foreign Key → users.id)
├── payment_method_id (Foreign Key → payment_methods.id)
├── amount (DECIMAL)
├── currency (VARCHAR)
├── status (ENUM: pending, completed, failed, refunded)
├── transaction_id (VARCHAR)
├── gateway_response (JSON)
├── processed_at (TIMESTAMP)
├── created_at (TIMESTAMP)
└── updated_at (TIMESTAMP)
```

#### جدول طرق الدفع | Payment Methods Table
```sql
payment_methods
├── id (Primary Key)
├── user_id (Foreign Key → users.id)
├── type (ENUM: credit_card, debit_card, bank_transfer, wallet)
├── provider (VARCHAR)
├── last_four (VARCHAR)
├── expiry_month (INTEGER)
├── expiry_year (INTEGER)
├── is_default (BOOLEAN)
├── is_active (BOOLEAN)
├── metadata (JSON)
├── created_at (TIMESTAMP)
└── updated_at (TIMESTAMP)
```

#### جدول تذاكر الدعم | Support Tickets Table
```sql
support_tickets
├── id (Primary Key)
├── user_id (Foreign Key → users.id)
├── ticket_number (VARCHAR, Unique)
├── subject (VARCHAR)
├── description (TEXT)
├── priority (ENUM: low, medium, high, urgent)
├── category (VARCHAR)
├── status (ENUM: open, in_progress, resolved, closed)
├── assigned_to (Foreign Key → users.id)
├── rating (INTEGER)
├── feedback (TEXT)
├── resolved_at (TIMESTAMP)
├── created_at (TIMESTAMP)
└── updated_at (TIMESTAMP)
```

#### جدول ردود التذاكر | Ticket Replies Table
```sql
ticket_replies
├── id (Primary Key)
├── ticket_id (Foreign Key → support_tickets.id)
├── user_id (Foreign Key → users.id)
├── message (TEXT)
├── is_internal (BOOLEAN)
├── attachments (JSON)
├── created_at (TIMESTAMP)
└── updated_at (TIMESTAMP)
```

#### جدول سجل الأنشطة | Activity Logs Table
```sql
activity_logs
├── id (Primary Key)
├── user_id (Foreign Key → users.id)
├── action (VARCHAR)
├── description (TEXT)
├── ip_address (VARCHAR)
├── user_agent (TEXT)
├── properties (JSON)
├── created_at (TIMESTAMP)
└── updated_at (TIMESTAMP)
```

## النماذج والعلاقات | Models & Relationships

### نموذج المستخدم | User Model
```php
class User extends Authenticatable
{
    // العلاقات | Relationships
    public function invoices() // hasMany
    public function payments() // hasMany
    public function paymentMethods() // hasMany
    public function supportTickets() // hasMany
    public function serviceProvider() // hasOne
    public function activityLogs() // hasMany
    
    // الخصائص المحسوبة | Computed Attributes
    public function getTotalPaidAttribute()
    public function getPendingAmountAttribute()
    public function getOverdueInvoicesCountAttribute()
}
```

### نموذج الفاتورة | Invoice Model
```php
class Invoice extends Model
{
    // العلاقات | Relationships
    public function user() // belongsTo
    public function serviceProvider() // belongsTo
    public function payments() // hasMany
    
    // النطاقات | Scopes
    public function scopePending($query)
    public function scopePaid($query)
    public function scopeOverdue($query)
    
    // الطرق | Methods
    public function markAsPaid()
    public function generatePDF()
    public function sendNotification()
}
```

### نموذج مقدم الخدمة | ServiceProvider Model
```php
class ServiceProvider extends Model
{
    // العلاقات | Relationships
    public function user() // belongsTo
    public function invoices() // hasMany
    
    // النطاقات | Scopes
    public function scopeActive($query)
    
    // الخصائص المحسوبة | Computed Attributes
    public function getTotalInvoicesAmountAttribute()
    public function getPendingInvoicesCountAttribute()
}
```

## وحدات التحكم | Controllers

### InvoiceController
```php
class InvoiceController extends Controller
{
    public function index()     // عرض قائمة الفواتير
    public function show($id)   // عرض فاتورة محددة
    public function pay($id)    // دفع فاتورة
    public function download($id) // تحميل PDF
    public function archive()   // أرشفة الفواتير القديمة
}
```

### PaymentController
```php
class PaymentController extends Controller
{
    public function index()           // سجل المدفوعات
    public function process($invoice) // معالجة الدفع
    public function callback()        // استقبال رد البوابة
    public function refund($payment)  // استرداد المبلغ
}
```

### DashboardController
```php
class DashboardController extends Controller
{
    public function index()     // لوحة التحكم الرئيسية
    public function stats()     // الإحصائيات
    public function recent()    // البيانات الحديثة
}
```

### Admin Controllers
```php
class AdminDashboardController extends Controller
class UserController extends Controller
class ReportController extends Controller
```

## السياسات | Policies

### InvoicePolicy
```php
class InvoicePolicy
{
    public function view(User $user, Invoice $invoice)
    public function pay(User $user, Invoice $invoice)
    public function download(User $user, Invoice $invoice)
}
```

### PaymentPolicy
```php
class PaymentPolicy
{
    public function view(User $user, Payment $payment)
    public function refund(User $user, Payment $payment)
}
```

## الوسطاء | Middleware

### SetLocale
```php
class SetLocale
{
    // تعيين اللغة حسب تفضيلات المستخدم أو الجلسة
    public function handle($request, Closure $next)
}
```

### CheckTwoFactorAuth
```php
class CheckTwoFactorAuth
{
    // التحقق من المصادقة الثنائية
    public function handle($request, Closure $next)
}
```

### LogUserActivity
```php
class LogUserActivity
{
    // تسجيل أنشطة المستخدم
    public function handle($request, Closure $next)
}
```

## الإشعارات | Notifications

### InvoiceCreated
```php
class InvoiceCreated extends Notification
{
    public function via($notifiable) // ['mail', 'database']
    public function toMail($notifiable)
    public function toDatabase($notifiable)
}
```

### InvoicePaid
```php
class InvoicePaid extends Notification
```

### InvoiceOverdue
```php
class InvoiceOverdue extends Notification
```

### PaymentCompleted
```php
class PaymentCompleted extends Notification
```

## الأوامر | Commands

### SendOverdueInvoiceReminders
```php
class SendOverdueInvoiceReminders extends Command
{
    // إرسال تذكيرات الفواتير المتأخرة
    public function handle()
}
```

### ArchiveOldInvoices
```php
class ArchiveOldInvoices extends Command
{
    // أرشفة الفواتير القديمة (أكثر من 6 أشهر)
    public function handle()
}
```

## المسارات | Routes

### مسارات المصادقة | Authentication Routes
```php
Route::middleware('guest')->group(function () {
    Route::get('login', [AuthenticatedSessionController::class, 'create']);
    Route::post('login', [AuthenticatedSessionController::class, 'store']);
    Route::get('register', [RegisteredUserController::class, 'create']);
    Route::post('register', [RegisteredUserController::class, 'store']);
});
```

### مسارات المستخدمين | User Routes
```php
Route::middleware(['auth', 'verified'])->group(function () {
    Route::get('/dashboard', [DashboardController::class, 'index']);
    Route::resource('invoices', InvoiceController::class);
    Route::resource('payments', PaymentController::class);
    Route::resource('support-tickets', SupportTicketController::class);
});
```

### مسارات الإدارة | Admin Routes
```php
Route::middleware(['auth', 'role:admin'])->prefix('admin')->group(function () {
    Route::get('/dashboard', [AdminDashboardController::class, 'index']);
    Route::resource('users', UserController::class);
    Route::resource('reports', ReportController::class);
});
```

## التكوين | Configuration

### ملف البيئة | Environment File
```env
APP_NAME="E-Bill Payment Platform"
APP_ENV=production
APP_KEY=base64:...
APP_DEBUG=false
APP_URL=https://your-domain.com
APP_LOCALE=en

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=ebill_platform
DB_USERNAME=username
DB_PASSWORD=password

MAIL_MAILER=smtp
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=your-email@gmail.com
MAIL_PASSWORD=your-password
MAIL_ENCRYPTION=tls

PAYMENT_GATEWAY_KEY=your-payment-gateway-key
PAYMENT_GATEWAY_SECRET=your-payment-gateway-secret
```

### تكوين الإشعارات | Notifications Configuration
```php
// config/notifications.php
return [
    'channels' => ['mail', 'database'],
    'invoice_created' => true,
    'invoice_paid' => true,
    'invoice_overdue' => true,
    'payment_completed' => true,
];
```

## الأمان | Security

### تشفير البيانات | Data Encryption
- كلمات المرور مشفرة باستخدام bcrypt
- البيانات الحساسة مشفرة في قاعدة البيانات
- رموز الجلسات آمنة ومشفرة

### حماية CSRF | CSRF Protection
- جميع النماذج محمية بـ CSRF tokens
- التحقق التلقائي من الرموز
- انتهاء صلاحية الرموز بعد فترة محددة

### التحقق من الصلاحيات | Authorization
- استخدام Laravel Policies
- فحص الصلاحيات في كل عملية
- تسجيل محاولات الوصول غير المصرح بها

## الأداء | Performance

### التخزين المؤقت | Caching
```php
// تخزين الإحصائيات مؤقتاً
Cache::remember('user_stats_' . $userId, 3600, function () {
    return $this->calculateUserStats();
});
```

### فهرسة قاعدة البيانات | Database Indexing
```sql
-- فهارس مهمة للأداء
CREATE INDEX idx_invoices_user_status ON invoices(user_id, status);
CREATE INDEX idx_payments_invoice_status ON payments(invoice_id, status);
CREATE INDEX idx_users_email ON users(email);
```

### تحسين الاستعلامات | Query Optimization
```php
// استخدام Eager Loading
$invoices = Invoice::with(['user', 'serviceProvider', 'payments'])->get();

// استخدام Pagination
$invoices = Invoice::paginate(20);
```

## النشر | Deployment

### متطلبات الخادم | Server Requirements
- PHP 8.1+
- MySQL 8.0+ أو PostgreSQL 13+
- Redis (للتخزين المؤقت)
- Supervisor (لإدارة الطوابير)
- SSL Certificate

### خطوات النشر | Deployment Steps
```bash
# 1. رفع الملفات
git clone <repository>
cd ebill-payment-platform

# 2. تثبيت التبعيات
composer install --optimize-autoloader --no-dev
npm install && npm run build

# 3. إعداد البيئة
cp .env.example .env
php artisan key:generate

# 4. إعداد قاعدة البيانات
php artisan migrate --force
php artisan db:seed --force

# 5. تحسين الأداء
php artisan config:cache
php artisan route:cache
php artisan view:cache

# 6. إعداد الصلاحيات
chmod -R 755 storage bootstrap/cache
chown -R www-data:www-data storage bootstrap/cache
```

### إعداد Cron Jobs
```bash
# إضافة إلى crontab
* * * * * cd /path/to/project && php artisan schedule:run >> /dev/null 2>&1
```

### إعداد Supervisor
```ini
[program:ebill-worker]
process_name=%(program_name)s_%(process_num)02d
command=php /path/to/project/artisan queue:work
autostart=true
autorestart=true
user=www-data
numprocs=2
redirect_stderr=true
stdout_logfile=/path/to/project/storage/logs/worker.log
```

## الصيانة | Maintenance

### النسخ الاحتياطي | Backup
```bash
# نسخ احتياطي يومي لقاعدة البيانات
mysqldump -u username -p database_name > backup_$(date +%Y%m%d).sql

# نسخ احتياطي للملفات
tar -czf files_backup_$(date +%Y%m%d).tar.gz storage/ public/uploads/
```

### مراقبة النظام | System Monitoring
```bash
# مراقبة السجلات
tail -f storage/logs/laravel.log

# مراقبة الأداء
php artisan horizon:status
php artisan queue:monitor
```

### التحديثات | Updates
```bash
# تحديث التبعيات
composer update
npm update

# تشغيل migrations جديدة
php artisan migrate

# إعادة تحميل التكوين
php artisan config:clear
php artisan cache:clear
```

## استكشاف الأخطاء | Troubleshooting

### مشاكل شائعة | Common Issues

#### مشكلة الصلاحيات | Permission Issues
```bash
sudo chown -R www-data:www-data storage bootstrap/cache
sudo chmod -R 755 storage bootstrap/cache
```

#### مشكلة قاعدة البيانات | Database Issues
```bash
php artisan migrate:status
php artisan migrate:rollback
php artisan migrate
```

#### مشكلة التخزين المؤقت | Cache Issues
```bash
php artisan cache:clear
php artisan config:clear
php artisan view:clear
php artisan route:clear
```

### سجلات الأخطاء | Error Logs
- Laravel logs: `storage/logs/laravel.log`
- Web server logs: `/var/log/apache2/` أو `/var/log/nginx/`
- Database logs: `/var/log/mysql/`

---

هذا التوثيق التقني يوفر دليلاً شاملاً للمطورين للعمل مع منصة دفع الفواتير الإلكترونية.

