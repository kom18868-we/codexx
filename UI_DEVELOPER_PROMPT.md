# eBill Payment Platform - UI Development Prompt

## Project Overview

You are tasked with creating a complete, modern, and user-friendly UI for the **eBill Payment Platform** - a comprehensive billing and payment management system. The backend is fully functional with all APIs tested and working. Your job is to create beautiful, responsive, and accessible frontend interfaces.

## Technical Stack

- **Framework**: Laravel Blade Templates
- **CSS Framework**: Tailwind CSS (already configured)
- **JavaScript**: Alpine.js (already configured)
- **Icons**: Heroicons (SVG icons)
- **PDF Generation**: DomPDF (for invoices and receipts)
- **Language Support**: English (en) and Arabic (ar) with RTL support
- **Theme**: Dark mode support required

## Design Principles

1. **Modern & Clean**: Use a modern, minimalist design with plenty of white space
2. **Consistent**: Maintain consistent design patterns throughout
3. **Responsive**: Fully responsive for mobile, tablet, and desktop
4. **Accessible**: WCAG 2.1 AA compliance
5. **Fast**: Optimize for performance and quick loading
6. **User-Friendly**: Intuitive navigation and clear call-to-actions
7. **Professional**: Business-appropriate design for financial transactions

## Color Scheme

- **Primary**: Indigo (#4F46E5)
- **Secondary**: Gray scale
- **Success**: Green (#10B981)
- **Warning**: Yellow (#F59E0B)
- **Error**: Red (#EF4444)
- **Info**: Blue (#3B82F6)

## User Roles & Permissions

The system has 4 main user roles:

1. **Admin**: Full system access, user management, reports, analytics
2. **Service Provider**: Create/manage invoices, view payments, manage customers
3. **Customer**: View invoices, make payments, manage payment methods, support tickets
4. **Support Agent**: Manage support tickets, assist customers

## Pages to Create

### 1. Authentication Pages (Already Created - Review & Enhance)

- ✅ Login (`resources/views/auth/login.blade.php`)
- ✅ Registration (`resources/views/auth/register.blade.php`)
- ✅ Password Reset (`resources/views/auth/forgot-password.blade.php`)
- ✅ Password Reset Form (`resources/views/auth/reset-password.blade.php`)
- ✅ Email Verification (`resources/views/auth/verify-email.blade.php`)
- ✅ Password Confirmation (`resources/views/auth/confirm-password.blade.php`)

**Enhancement Needed**: Add better styling, error handling UI, loading states

---

### 2. Dashboard Pages

#### 2.1 Customer Dashboard (`resources/views/dashboard/customer.blade.php`)
**Status**: Partially created - needs enhancement

**Features to Display**:
- Welcome message with user name
- Statistics Cards:
  - Total Invoices
  - Pending Invoices
  - Overdue Invoices
  - Total Paid Amount
  - Pending Amount
  - Paid Invoices Count
- Upcoming Due Dates (invoices due in next 7 days)
- Recent Invoices (last 5)
- Recent Payments (last 5)
- Quick Actions:
  - View All Invoices
  - Make Payment
  - Create Support Ticket

**Design Requirements**:
- Use card-based layout
- Color-coded status badges (pending=yellow, paid=green, overdue=red)
- Interactive charts (optional - use Chart.js if needed)
- Responsive grid layout

#### 2.2 Admin Dashboard (`resources/views/admin/dashboard.blade.php`)
**Status**: Basic structure exists - needs full implementation

**Features to Display**:
- Overall Statistics:
  - Total Users
  - Active Users
  - Total Invoices
  - Pending Invoices
  - Overdue Invoices
  - Paid Invoices
  - Total Payments
  - Total Revenue
  - Open Tickets
  - Resolved Tickets
  - Active Service Providers
- Monthly Revenue Chart (line/bar chart)
- Revenue by Service Provider (bar chart)
- Payment Status Distribution (pie chart)
- Invoice Status Distribution (pie chart)
- Recent Activity:
  - Recent Invoices (table)
  - Recent Payments (table)
  - Recent Tickets (table)
- Revenue Growth Indicator (this month vs last month)
- New Users This Month

**Design Requirements**:
- Dashboard-style layout with widgets
- Use Chart.js or similar for visualizations
- Color-coded metrics
- Exportable reports button
- Real-time updates (optional)

#### 2.3 Service Provider Dashboard (`resources/views/dashboard/provider.blade.php`)
**Status**: Needs creation

**Features to Display**:
- Provider-specific statistics
- Recent invoices created
- Payment status overview
- Monthly revenue chart
- Customer list (top customers)
- Quick actions to create invoice

#### 2.4 Support Agent Dashboard (`resources/views/dashboard/support.blade.php`)
**Status**: Needs creation

**Features to Display**:
- Assigned tickets
- Unassigned tickets
- Ticket statistics
- Recent ticket activity
- Quick actions

---

### 3. Invoice Management Pages

#### 3.1 Invoice List (`resources/views/invoices/index.blade.php`)
**Status**: Basic structure - needs full implementation

**Features**:
- Data table with columns:
  - Invoice Number
  - Title
  - Customer/Service Provider
  - Amount
  - Status (badge)
  - Due Date
  - Issue Date
  - Actions (View, Edit, Download, Delete)
- Filters:
  - Status dropdown (All, Pending, Paid, Overdue)
  - Date range picker
  - Search box (invoice number, title, description)
- Pagination
- Bulk actions (for admin)
- Export to CSV/Excel button
- Create Invoice button (if user has permission)

**Design Requirements**:
- Responsive table (mobile: card view)
- Sortable columns
- Status badges with colors
- Hover effects on rows
- Empty state with illustration

#### 3.2 Create Invoice (`resources/views/invoices/create.blade.php`)
**Status**: Basic structure - needs full implementation

**Form Fields**:
- Service Provider (dropdown - for admin)
- Customer (user search/select)
- Title (required)
- Description (textarea)
- Amount (number, required)
- Tax Amount (number, optional)
- Due Date (date picker)
- Issue Date (date picker, default: today)
- Status (dropdown: pending, paid, overdue)

**Design Requirements**:
- Multi-step form (optional)
- Real-time total calculation (amount + tax)
- Form validation with error messages
- Save as Draft option
- Preview before submit

#### 3.3 View Invoice (`resources/views/invoices/show.blade.php`)
**Status**: Basic structure - needs full implementation

**Display**:
- Invoice header with logo
- Invoice number and dates
- Customer/Provider information
- Line items table
- Subtotal, Tax, Total
- Payment status and history
- Actions:
  - Edit (if not paid)
  - Download PDF
  - Mark as Paid
  - Delete (if not paid)
  - Make Payment (for customers)

**Design Requirements**:
- Print-friendly layout
- Professional invoice design
- Payment history timeline
- Status indicator

#### 3.4 Edit Invoice (`resources/views/invoices/edit.blade.php`)
**Status**: Basic structure - needs full implementation

**Similar to Create but pre-filled with existing data**
- Disable editing if invoice is paid
- Show warning if editing paid invoice

#### 3.5 Invoice PDF (`resources/views/invoices/pdf.blade.php`)
**Status**: Basic structure - needs full implementation

**Requirements**:
- Print-optimized layout
- Company logo
- Professional formatting
- All invoice details
- Payment instructions
- QR code (optional)

---

### 4. Payment Management Pages

#### 4.1 Payment List (`resources/views/payments/index.blade.php`)
**Status**: Basic structure - needs full implementation

**Features**:
- Data table:
  - Payment Reference
  - Invoice Number
  - Customer
  - Amount
  - Status
  - Payment Method
  - Date
  - Actions
- Filters: Status, Date range, Payment method
- Search functionality
- Export option

#### 4.2 Create Payment (`resources/views/payments/create.blade.php`)
**Status**: Basic structure - needs full implementation

**Form Fields**:
- Invoice selection (if not pre-selected)
- Payment Method (dropdown)
- Amount (with remaining amount display)
- Payment Type (Full/Partial)
- Notes (optional)
- Gateway selection (if multiple)

**Design Requirements**:
- Show invoice details
- Real-time remaining amount calculation
- Payment method cards
- Confirmation step

#### 4.3 View Payment (`resources/views/payments/show.blade.php`)
**Status**: Basic structure - needs full implementation

**Display**:
- Payment details
- Invoice information
- Payment method used
- Transaction ID
- Status timeline
- Actions: Download Receipt, Refund (if applicable)

#### 4.4 Payment Receipt PDF (`resources/views/payments/receipt.blade.php`)
**Status**: Basic structure - needs full implementation

**Requirements**:
- Professional receipt design
- Payment confirmation
- Transaction details
- Company information

---

### 5. Payment Method Management Pages

#### 5.1 Payment Methods List (`resources/views/payment-methods/index.blade.php`)
**Status**: Basic structure - needs full implementation

**Features**:
- List of payment methods (cards, bank accounts, etc.)
- Display:
  - Type (Card, Bank Account, etc.)
  - Last 4 digits/Account number
  - Default indicator
  - Status (Active/Inactive)
  - Actions (Edit, Delete, Set as Default)
- Add New Payment Method button

**Design Requirements**:
- Card-based layout
- Visual payment method icons
- Default badge
- Security indicators

#### 5.2 Create Payment Method (`resources/views/payment-methods/create.blade.php`)
**Status**: Basic structure - needs full implementation

**Form Fields** (varies by type):
- Payment Method Type (Card, Bank Account, etc.)
- For Card:
  - Card Number (masked input)
  - Cardholder Name
  - Expiry Date
  - CVV
  - Billing Address
- For Bank Account:
  - Account Number
  - Bank Name
  - Account Holder Name
  - Routing Number
- Set as Default checkbox

**Design Requirements**:
- Multi-step form for different types
- Secure input fields
- Validation
- Preview before save

---

### 6. Support Ticket Pages

#### 6.1 Tickets List (`resources/views/tickets/index.blade.php`)
**Status**: Basic structure - needs full implementation

**Features**:
- Data table:
  - Ticket ID
  - Subject
  - Status (badge)
  - Priority
  - Assigned To
  - Created Date
  - Last Updated
  - Actions
- Filters: Status, Priority, Assigned To
- Search
- Create Ticket button

#### 6.2 Create Ticket (`resources/views/tickets/create.blade.php`)
**Status**: Basic structure - needs full implementation

**Form Fields**:
- Subject (required)
- Category (dropdown)
- Priority (dropdown: Low, Medium, High, Urgent)
- Description (rich text editor)
- Attachments (file upload)

#### 6.3 View Ticket (`resources/views/tickets/show.blade.php`)
**Status**: Basic structure - needs full implementation

**Display**:
- Ticket header with status
- Ticket details
- Conversation thread (replies)
- Reply form
- Actions:
  - Reply
  - Close Ticket
  - Assign (for agents)
  - Rate (for customers after close)

**Design Requirements**:
- Chat-like interface for replies
- File attachment display
- Status timeline
- User avatars

#### 6.4 Edit Ticket (`resources/views/tickets/edit.blade.php`)
**Status**: Basic structure - needs full implementation

**For agents/admins to update ticket details**

---

### 7. Admin Pages

#### 7.1 User Management (`resources/views/admin/users/index.blade.php`)
**Status**: Basic structure - needs full implementation

**Features**:
- User list table:
  - Name
  - Email
  - Role
  - Status (Active/Inactive)
  - Created Date
  - Actions
- Filters: Role, Status, Search
- Create User button
- Bulk actions

#### 7.2 Create User (`resources/views/admin/users/create.blade.php`)
**Status**: Basic structure - needs full implementation

**Form Fields**:
- Name
- Email
- Password
- Phone
- Role (multi-select)
- Status (Active/Inactive)
- Permissions (optional)

#### 7.3 View User (`resources/views/admin/users/show.blade.php`)
**Status**: Basic structure - needs full implementation

**Display**:
- User profile
- Role and permissions
- Activity history
- Associated invoices/payments
- Actions: Edit, Toggle Status, Delete

#### 7.4 Edit User (`resources/views/admin/users/edit.blade.php`)
**Status**: Basic structure - needs full implementation

**Similar to Create but pre-filled**

---

### 8. Reports Pages

#### 8.1 Reports Dashboard (`resources/views/admin/reports/index.blade.php`)
**Status**: Basic structure - needs full implementation

**Features**:
- Report type selection
- Date range picker
- Quick report cards
- Export options

#### 8.2 Invoice Reports (`resources/views/admin/reports/invoices.blade.php`)
**Status**: Basic structure - needs full implementation

**Features**:
- Invoice statistics
- Filtered invoice list
- Charts and graphs
- Export to CSV/Excel/PDF

#### 8.3 Payment Reports (`resources/views/admin/reports/payments.blade.php`)
**Status**: Basic structure - needs full implementation

**Similar to Invoice Reports but for payments**

#### 8.4 User Reports (`resources/views/admin/reports/users.blade.php`)
**Status**: Basic structure - needs full implementation

**User statistics and analytics**

---

### 9. Profile Pages

#### 9.1 Edit Profile (`resources/views/profile/edit.blade.php`)
**Status**: Already created - needs enhancement

**Form Fields**:
- Name
- Email
- Phone
- Avatar upload
- Address
- Save button

#### 9.2 Security Settings (`resources/views/profile/security.blade.php`)
**Status**: Basic structure - needs full implementation

**Features**:
- Change Password form
- Two-Factor Authentication (if implemented)
- Active Sessions list
- Logout from other devices
- Security history

#### 9.3 Preferences (`resources/views/profile/preferences.blade.php`)
**Status**: Basic structure - needs full implementation

**Features**:
- Language selection
- Theme selection (Light/Dark)
- Email notifications preferences
- Timezone
- Date format
- Currency

---

## Component Requirements

### Reusable Components (Create in `resources/views/components/`)

1. **Status Badge** (`status-badge.blade.php`)
   - Props: status, size
   - Color-coded badges

2. **Data Table** (`data-table.blade.php`)
   - Props: columns, data, actions
   - Sortable, filterable, paginated

3. **Modal** (`modal.blade.php`)
   - Already exists - enhance if needed

4. **Form Input** (`form-input.blade.php`)
   - Already exists - enhance with validation display

5. **Card** (`card.blade.php`)
   - Reusable card component

6. **Empty State** (`empty-state.blade.php`)
   - For empty lists with illustration

7. **Loading Spinner** (`loading.blade.php`)
   - For async operations

8. **Confirmation Dialog** (`confirm-dialog.blade.php`)
   - For delete/important actions

9. **Date Picker** (`date-picker.blade.php`)
   - Reusable date input

10. **File Upload** (`file-upload.blade.php`)
    - For attachments

---

## Design Specifications

### Typography
- **Headings**: Bold, clear hierarchy
- **Body**: Readable font size (16px base)
- **Arabic**: Use Noto Sans Arabic font (already configured)

### Spacing
- Consistent spacing scale (4px, 8px, 16px, 24px, 32px, 48px)
- Card padding: 24px
- Section spacing: 32px

### Icons
- Use Heroicons (already available)
- Consistent icon size: 20px for inline, 24px for buttons

### Buttons
- Primary: Indigo background, white text
- Secondary: Gray border, gray text
- Danger: Red background/text
- Sizes: sm, md, lg
- Loading states

### Forms
- Label above input
- Error messages below input (red text)
- Success indicators
- Required field indicator (*)

### Tables
- Hover effect on rows
- Alternating row colors (optional)
- Responsive: stack on mobile
- Action buttons in last column

---

## Responsive Design

### Breakpoints (Tailwind default)
- **Mobile**: < 640px
- **Tablet**: 640px - 1024px
- **Desktop**: > 1024px

### Mobile Considerations
- Hamburger menu
- Stacked forms
- Card view instead of tables
- Bottom navigation (optional)
- Touch-friendly buttons (min 44px)

---

## Accessibility Requirements

1. **Keyboard Navigation**: All interactive elements accessible via keyboard
2. **Screen Readers**: Proper ARIA labels
3. **Color Contrast**: WCAG AA compliant (4.5:1 for text)
4. **Focus Indicators**: Visible focus states
5. **Alt Text**: All images have alt text
6. **Form Labels**: All inputs have associated labels
7. **Error Messages**: Clear, descriptive error messages

---

## Internationalization (i18n)

- **Languages**: English (en) and Arabic (ar)
- **RTL Support**: Full RTL layout for Arabic
- **Translation Keys**: Use Laravel's `__()` helper
- **Date/Time**: Format based on locale
- **Currency**: Format based on locale

**Example**:
```blade
{{ __('Invoices') }}
{{ __('Total: :amount', ['amount' => $total]) }}
```

---

## Dark Mode

- Toggle in navigation
- Persist preference in localStorage
- Smooth transitions
- All components support dark mode
- Use Tailwind's `dark:` prefix

---

## Animation & Interactions

- **Transitions**: Smooth 150-300ms transitions
- **Hover Effects**: Subtle scale/shadow changes
- **Loading States**: Skeleton screens or spinners
- **Success/Error**: Toast notifications
- **Page Transitions**: Fade in/out (optional)

---

## Performance Optimization

1. **Lazy Loading**: Images below fold
2. **Pagination**: Limit items per page (15-50)
3. **Caching**: Cache static content
4. **Minification**: CSS/JS minified
5. **CDN**: Use CDN for fonts/icons

---

## Testing Requirements

1. **Cross-Browser**: Chrome, Firefox, Safari, Edge
2. **Devices**: Test on real devices
3. **Responsive**: Test all breakpoints
4. **Accessibility**: Use screen reader testing
5. **Performance**: Lighthouse score > 90

---

## File Structure Reference

```
resources/views/
├── layouts/
│   ├── app.blade.php (main layout - already exists)
│   ├── guest.blade.php (auth layout - already exists)
│   └── navigation.blade.php (nav component - already exists)
├── components/ (reusable components)
├── auth/ (authentication - already exists, enhance)
├── dashboard/
│   ├── customer.blade.php (enhance)
│   ├── provider.blade.php (create)
│   └── support.blade.php (create)
├── invoices/
│   ├── index.blade.php (enhance)
│   ├── create.blade.php (enhance)
│   ├── show.blade.php (enhance)
│   ├── edit.blade.php (enhance)
│   └── pdf.blade.php (enhance)
├── payments/
│   ├── index.blade.php (enhance)
│   ├── create.blade.php (enhance)
│   ├── show.blade.php (enhance)
│   └── receipt.blade.php (enhance)
├── payment-methods/
│   ├── index.blade.php (enhance)
│   └── create.blade.php (enhance)
├── tickets/
│   ├── index.blade.php (enhance)
│   ├── create.blade.php (enhance)
│   ├── show.blade.php (enhance)
│   └── edit.blade.php (enhance)
├── admin/
│   ├── dashboard.blade.php (enhance)
│   ├── users/
│   │   ├── index.blade.php (enhance)
│   │   ├── create.blade.php (enhance)
│   │   ├── show.blade.php (enhance)
│   │   └── edit.blade.php (enhance)
│   └── reports/
│       ├── index.blade.php (enhance)
│       ├── invoices.blade.php (enhance)
│       ├── payments.blade.php (enhance)
│       └── users.blade.php (enhance)
└── profile/
    ├── edit.blade.php (enhance)
    ├── security.blade.php (enhance)
    └── preferences.blade.php (enhance)
```

---

## Backend Integration

All backend endpoints are ready. Use these routes:

### Available Routes

#### Dashboard
- `route('dashboard')` - Main dashboard (role-based)

#### Invoices
- `route('invoices.index')` - List invoices
- `route('invoices.create')` - Create invoice form
- `route('invoices.store')` - Store new invoice (POST)
- `route('invoices.show', $invoice)` - View invoice
- `route('invoices.edit', $invoice)` - Edit invoice form
- `route('invoices.update', $invoice)` - Update invoice (PUT/PATCH)
- `route('invoices.destroy', $invoice)` - Delete invoice (DELETE)
- `route('invoices.download', $invoice)` - Download PDF
- `route('invoices.markAsPaid', $invoice)` - Mark as paid (POST)
- `route('invoices.archive')` - Archive old invoices (POST)

#### Payments
- `route('payments.index')` - List payments
- `route('payments.create')` - Create payment form
- `route('payments.store')` - Store new payment (POST)
- `route('payments.show', $payment)` - View payment
- `route('payments.destroy', $payment)` - Delete payment (DELETE)
- `route('payments.receipt', $payment)` - Download receipt PDF

#### Payment Methods
- `route('payment-methods.index')` - List payment methods
- `route('payment-methods.create')` - Create payment method form
- `route('payment-methods.store')` - Store new payment method (POST)
- `route('payment-methods.update', $method)` - Update payment method (PUT/PATCH)
- `route('payment-methods.destroy', $method)` - Delete payment method (DELETE)
- `route('payment-methods.makeDefault', $method)` - Set as default (POST)

#### Support Tickets
- `route('tickets.index')` - List tickets
- `route('tickets.create')` - Create ticket form
- `route('tickets.store')` - Store new ticket (POST)
- `route('tickets.show', $ticket)` - View ticket
- `route('tickets.edit', $ticket)` - Edit ticket form
- `route('tickets.update', $ticket)` - Update ticket (PUT/PATCH)
- `route('tickets.destroy', $ticket)` - Delete ticket (DELETE)
- `route('tickets.reply', $ticket)` - Add reply (POST)
- `route('tickets.close', $ticket)` - Close ticket (POST)
- `route('tickets.rate', $ticket)` - Rate ticket (POST)

#### Admin Routes
- `route('admin.dashboard')` - Admin dashboard
- `route('admin.users.index')` - List users
- `route('admin.users.create')` - Create user form
- `route('admin.users.store')` - Store new user (POST)
- `route('admin.users.show', $user)` - View user
- `route('admin.users.edit', $user)` - Edit user form
- `route('admin.users.update', $user)` - Update user (PUT/PATCH)
- `route('admin.users.destroy', $user)` - Delete user (DELETE)
- `route('admin.users.toggleStatus', $user)` - Toggle user status (POST)
- `route('admin.users.assignRole', $user)` - Assign role (POST)
- `route('admin.reports.index')` - Reports dashboard
- `route('admin.reports.invoices')` - Invoice reports
- `route('admin.reports.payments')` - Payment reports
- `route('admin.reports.users')` - User reports
- `route('admin.reports.export')` - Export reports (POST)
- `route('admin.reports.schedule')` - Schedule reports (POST)

#### Profile Routes
- `route('profile.edit')` - Edit profile
- `route('profile.update')` - Update profile (PATCH)
- `route('profile.destroy')` - Delete account (DELETE)
- `route('profile.security')` - Security settings
- `route('profile.preferences')` - User preferences

#### Language Routes
- `route('language.switch')` - Switch language (GET/POST)
- `route('language.current')` - Get current language
- `route('language.available')` - Get available languages

**Form Submission Example**:
```blade
<form method="POST" action="{{ route('invoices.store') }}">
    @csrf
    <!-- form fields -->
    <button type="submit">Create Invoice</button>
</form>
```

**Flash Messages**:
```blade
@if (session('success'))
    <div class="alert alert-success">{{ session('success') }}</div>
@endif

@if (session('error'))
    <div class="alert alert-error">{{ session('error') }}</div>
@endif
```

**Validation Errors**:
```blade
@error('field_name')
    <span class="text-red-500">{{ $message }}</span>
@enderror
```

---

## Deliverables

1. **All Blade templates** with complete UI
2. **Reusable components** in components directory
3. **Responsive design** for all screen sizes
4. **Dark mode** support
5. **RTL support** for Arabic
6. **Accessibility** compliance
7. **Documentation** for custom components

---

## Design Inspiration

- **Financial Dashboards**: Stripe Dashboard, PayPal Business
- **Invoice Systems**: FreshBooks, Invoice Ninja
- **Admin Panels**: Laravel Nova, Filament
- **Modern UI**: Tailwind UI components, Shadcn UI

---

## Questions to Clarify

1. Company logo and branding colors?
2. Preferred chart library (Chart.js, ApexCharts, etc.)?
3. Rich text editor preference (TinyMCE, Quill, etc.)?
4. File upload size limits?
5. Any specific design system to follow?

---

## Getting Started

1. Review existing layouts and components
2. Start with authentication pages (enhance existing)
3. Build dashboard pages
4. Create CRUD pages (invoices, payments, etc.)
5. Add admin pages
6. Implement reports
7. Add profile pages
8. Test responsive design
9. Test dark mode
10. Test RTL (Arabic)
11. Accessibility audit
12. Performance optimization

---

## Support

- Backend API documentation: Check routes in `routes/web.php`
- Models: Check `app/Models/` for available relationships
- Policies: Check `app/Policies/` for authorization rules
- Existing components: Review `resources/views/components/`

---

**Good luck! Create something beautiful and functional! 🚀**

