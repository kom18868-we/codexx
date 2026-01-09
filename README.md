# منصة دفع الفواتير الإلكترونية | E-Bill Payment Platform

## نظرة عامة | Overview

منصة دفع فواتير إلكترونية حديثة ومهنية مبنية باستخدام Laravel 10+ مع دعم كامل للغتين العربية والإنجليزية وواجهات مستخدم أنيقة ومتجاوبة.

A modern and professional e-bill payment platform built with Laravel 10+ featuring full Arabic and English language support with elegant and responsive user interfaces.

## الميزات الرئيسية | Key Features

### 🔐 نظام المصادقة والأمان | Authentication & Security
- تسجيل الدخول والتسجيل الآمن | Secure login and registration
- إعادة تعيين كلمة المرور | Password reset functionality
- المصادقة الثنائية (2FA) | Two-factor authentication
- إدارة الجلسات المتقدمة | Advanced session management
- تسجيل الخروج من جميع الأجهزة | Logout from all devices
- انتهاء صلاحية الجلسة التلقائي | Automatic session timeout
- سجل الأمان والأنشطة | Security and activity logs

### 👥 إدارة المستخدمين | User Management
- أدوار ومستويات صلاحيات متعددة | Multiple roles and permission levels
- العملاء (Customers) | Customers
- مقدمو الخدمات (Service Providers) | Service Providers  
- المديرون (Administrators) | Administrators
- إدارة الملف الشخصي | Profile management
- تغيير كلمة المرور | Password change
- تحديث المعلومات الشخصية | Personal information updates

### 📄 إدارة الفواتير | Invoice Management
- عرض وتصفية الفواتير | View and filter invoices
- البحث في الفواتير | Invoice search functionality
- دفع الفواتير أونلاين | Online invoice payment
- تحميل الفواتير بصيغة PDF | PDF invoice download
- طباعة الفواتير | Invoice printing
- أرشفة الفواتير التلقائية بعد 6 أشهر | Automatic archiving after 6 months
- حالات الفواتير المختلفة (معلقة، مدفوعة، متأخرة، ملغية) | Various invoice statuses

### 💳 إدارة المدفوعات | Payment Management
- سجل المعاملات الكامل | Complete transaction history
- إضافة وإزالة طرق الدفع | Add and remove payment methods
- تعيين طريقة دفع افتراضية | Set default payment method
- معالجة المدفوعات الآمنة | Secure payment processing
- إشعارات المدفوعات | Payment notifications

### 🎫 نظام الدعم الفني | Support System
- إنشاء تذاكر الدعم | Create support tickets
- الرد على التذاكر | Reply to tickets
- إغلاق التذاكر | Close tickets
- تقييم الخدمة | Service rating
- إرسال الملاحظات والاقتراحات | Send feedback and suggestions
- تتبع حالة التذاكر | Track ticket status

### 🔔 نظام الإشعارات | Notification System
- إشعارات فورية داخل التطبيق | Real-time in-app notifications
- إشعارات البريد الإلكتروني | Email notifications
- سجل الإشعارات | Notification history
- إشعارات الفواتير الجديدة | New invoice notifications
- تذكيرات الفواتير المتأخرة | Overdue invoice reminders
- إشعارات المدفوعات | Payment notifications

### 📊 التقارير والإحصائيات | Reports & Analytics
- تقارير الفواتير المفصلة | Detailed invoice reports
- تقارير المدفوعات | Payment reports
- تقارير المستخدمين | User reports
- تصدير التقارير بصيغ PDF و Excel | Export reports in PDF and Excel
- جدولة التقارير الدورية | Schedule periodic reports
- إحصائيات لوحة التحكم | Dashboard statistics

### 🌐 الدعم متعدد اللغات | Multi-language Support
- دعم كامل للعربية والإنجليزية | Full Arabic and English support
- تبديل اللغة الفوري | Instant language switching
- دعم RTL/LTR | RTL/LTR support
- ترجمة شاملة لجميع النصوص | Complete text translation
- حفظ تفضيلات اللغة | Save language preferences

### 🎨 التصميم والواجهة | Design & Interface
- تصميم متجاوب للجوال والحاسوب | Mobile and desktop responsive design
- واجهة أنيقة وحديثة | Elegant and modern interface
- دعم الوضع المظلم والفاتح | Dark and light mode support
- تصميم متوافق مع معايير الوصول | Accessibility compliant design
- رموز وأيقونات واضحة | Clear icons and symbols
- تجربة مستخدم محسنة | Optimized user experience

## المتطلبات التقنية | Technical Requirements

### متطلبات الخادم | Server Requirements
- PHP 8.1 أو أحدث | PHP 8.1 or higher
- Laravel 10+ 
- MySQL 8.0 أو SQLite | MySQL 8.0 or SQLite
- Composer
- Node.js & NPM
- Web server (Apache/Nginx)

### المكتبات والحزم | Libraries & Packages
- **Laravel Breeze** - نظام المصادقة | Authentication system
- **Spatie Laravel Permission** - إدارة الأدوار والصلاحيات | Roles and permissions
- **Laravel Notifications** - نظام الإشعارات | Notification system
- **DOMPDF** - تصدير PDF | PDF export
- **Laravel Excel** - تصدير Excel | Excel export
- **TailwindCSS** - إطار عمل CSS | CSS framework

## التثبيت والإعداد | Installation & Setup

### 1. استنساخ المشروع | Clone Project
```bash
git clone <repository-url>
cd ebill-payment-platform
```

### 2. تثبيت التبعيات | Install Dependencies
```bash
# تثبيت تبعيات PHP
composer install

# تثبيت تبعيات Node.js
npm install
```

### 3. إعداد البيئة | Environment Setup
```bash
# نسخ ملف البيئة
cp .env.example .env

# توليد مفتاح التطبيق
php artisan key:generate
```

### 4. إعداد قاعدة البيانات | Database Setup
```bash
# تحديث ملف .env بمعلومات قاعدة البيانات
# تشغيل migrations
php artisan migrate

# تشغيل seeders لإنشاء البيانات التجريبية
php artisan db:seed
```

### 5. بناء الأصول | Build Assets
```bash
npm run build
```

### 6. تشغيل التطبيق | Run Application
```bash
php artisan serve
```

## هيكل المشروع | Project Structure

```
ebill-payment-platform/
├── app/
│   ├── Http/
│   │   ├── Controllers/          # وحدات التحكم
│   │   ├── Middleware/           # الوسطاء
│   │   └── Requests/             # طلبات التحقق
│   ├── Models/                   # النماذج
│   ├── Notifications/            # الإشعارات
│   └── Policies/                 # السياسات
├── database/
│   ├── migrations/               # ملفات الهجرة
│   └── seeders/                  # ملفات البذر
├── resources/
│   ├── views/                    # قوالب Blade
│   ├── lang/                     # ملفات الترجمة
│   └── css/                      # ملفات الأنماط
└── routes/                       # ملفات المسارات
```

## الاستخدام | Usage

### تسجيل الدخول | Login
- انتقل إلى `/login`
- أدخل البريد الإلكتروني وكلمة المرور
- يمكن استخدام الحسابات التجريبية:
  - العميل: `ahmed@example.com` / `password`
  - المدير: `admin@example.com` / `password`

### لوحة التحكم | Dashboard
- عرض الإحصائيات العامة
- الفواتير الحديثة
- المدفوعات الأخيرة
- تواريخ الاستحقاق القادمة

### إدارة الفواتير | Invoice Management
- عرض جميع الفواتير
- تصفية حسب الحالة والتاريخ
- دفع الفواتير المعلقة
- تحميل PDF

### تبديل اللغة | Language Switching
- استخدم القائمة المنسدلة في أعلى الصفحة
- التبديل الفوري بين العربية والإنجليزية
- حفظ التفضيل في الملف الشخصي

## الأمان | Security

### الميزات الأمنية | Security Features
- تشفير كلمات المرور باستخدام bcrypt
- حماية CSRF
- تنظيف المدخلات
- التحقق من الصلاحيات
- تسجيل الأنشطة
- إدارة الجلسات الآمنة

### أفضل الممارسات | Best Practices
- تحديث كلمات المرور بانتظام
- تفعيل المصادقة الثنائية
- مراجعة سجل الأنشطة
- تسجيل الخروج من الأجهزة غير المستخدمة

## الدعم والصيانة | Support & Maintenance

### سجلات النظام | System Logs
- سجلات Laravel في `storage/logs/`
- سجلات الأنشطة في قاعدة البيانات
- سجلات الأخطاء والتحذيرات

### النسخ الاحتياطي | Backup
```bash
# نسخ احتياطي لقاعدة البيانات
php artisan backup:run

# نسخ احتياطي للملفات
tar -czf backup.tar.gz storage/ public/uploads/
```

### التحديثات | Updates
```bash
# تحديث التبعيات
composer update
npm update

# تشغيل migrations جديدة
php artisan migrate

# إعادة بناء الأصول
npm run build
```

## المساهمة | Contributing

نرحب بالمساهمات! يرجى اتباع الخطوات التالية:

1. Fork المشروع
2. إنشاء فرع للميزة الجديدة
3. Commit التغييرات
4. Push إلى الفرع
5. إنشاء Pull Request

## الترخيص | License

هذا المشروع مرخص تحت رخصة MIT. راجع ملف LICENSE للتفاصيل.

## الاتصال | Contact

للدعم الفني أو الاستفسارات، يرجى التواصل عبر:
- البريد الإلكتروني: support@ebill-platform.com
- الموقع الإلكتروني: https://ebill-platform.com

---

© 2025 منصة دفع الفواتير الإلكترونية. جميع الحقوق محفوظة.

