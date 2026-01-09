# UI Developer Quick Start Guide

## 🚀 Getting Started in 5 Minutes

### 1. Review Existing Structure

```bash
# Check existing views
ls resources/views/

# Check layouts
cat resources/views/layouts/app.blade.php

# Check components
ls resources/views/components/
```

### 2. Start with One Page

**Recommended Order:**
1. ✅ Enhance `dashboard/customer.blade.php` (partially done)
2. ✅ Enhance `invoices/index.blade.php` (basic structure exists)
3. ✅ Create full `invoices/show.blade.php`
4. Continue with other pages...

### 3. Use This Template for New Pages

```blade
@extends('layouts.app')

@section('title', __('Page Title'))

@section('content')
<div class="space-y-6">
    <!-- Page Header -->
    <div class="flex justify-between items-center">
        <h1 class="text-2xl font-bold text-gray-900 dark:text-white">
            {{ __('Page Title') }}
        </h1>
        <a href="{{ route('create.route') }}" 
           class="btn btn-primary">
            {{ __('Create New') }}
        </a>
    </div>

    <!-- Content -->
    <div class="bg-white dark:bg-gray-800 shadow rounded-lg p-6">
        <!-- Your content here -->
    </div>
</div>
@endsection
```

### 4. Common Patterns

#### Flash Messages
```blade
@if (session('success'))
    <div class="mb-4 bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded">
        {{ session('success') }}
    </div>
@endif
```

#### Form with Validation
```blade
<form method="POST" action="{{ route('store.route') }}">
    @csrf
    
    <div class="mb-4">
        <label class="block text-sm font-medium text-gray-700 dark:text-gray-300">
            {{ __('Field Label') }} <span class="text-red-500">*</span>
        </label>
        <input type="text" 
               name="field_name" 
               value="{{ old('field_name') }}"
               class="mt-1 block w-full rounded-md border-gray-300 shadow-sm">
        @error('field_name')
            <p class="mt-1 text-sm text-red-600">{{ $message }}</p>
        @enderror
    </div>
    
    <button type="submit" class="btn btn-primary">
        {{ __('Submit') }}
    </button>
</form>
```

#### Data Table
```blade
<div class="overflow-x-auto">
    <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
            <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">
                    {{ __('Column 1') }}
                </th>
            </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
            @forelse($items as $item)
                <tr>
                    <td class="px-6 py-4 whitespace-nowrap">
                        {{ $item->field }}
                    </td>
                </tr>
            @empty
                <tr>
                    <td colspan="3" class="px-6 py-4 text-center text-gray-500">
                        {{ __('No items found') }}
                    </td>
                </tr>
            @endforelse
        </tbody>
    </table>
</div>
```

#### Status Badge
```blade
<span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium
    @if($status === 'paid') bg-green-100 text-green-800
    @elseif($status === 'pending') bg-yellow-100 text-yellow-800
    @elseif($status === 'overdue') bg-red-100 text-red-800
    @else bg-gray-100 text-gray-800 @endif">
    {{ ucfirst($status) }}
</span>
```

### 5. Quick Reference

#### Tailwind Classes You'll Use Most
- **Container**: `max-w-7xl mx-auto px-4 sm:px-6 lg:px-8`
- **Card**: `bg-white dark:bg-gray-800 shadow rounded-lg p-6`
- **Button Primary**: `bg-indigo-600 text-white px-4 py-2 rounded hover:bg-indigo-700`
- **Button Secondary**: `bg-gray-200 text-gray-800 px-4 py-2 rounded hover:bg-gray-300`
- **Input**: `block w-full rounded-md border-gray-300 shadow-sm`
- **Badge**: `inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium`

#### Available Variables in Views
- `$user` or `Auth::user()` - Current authenticated user
- `$invoices` - Invoice collection (paginated)
- `$payments` - Payment collection
- `$tickets` - Ticket collection
- `$stats` - Statistics array (in dashboards)
- `old('field')` - Old input values (for forms)

#### Helper Functions
- `__('key')` - Translation
- `route('name')` - Generate route URL
- `url('path')` - Generate URL
- `asset('path')` - Asset URL
- `number_format($amount, 2)` - Format currency
- `$date->format('Y-m-d')` - Format date

### 6. Testing Your Work

```bash
# Start development server
php artisan serve

# Visit in browser
http://localhost:8000

# Test as different users
# Login with different roles to see different views
```

### 7. Priority Pages (Do These First)

1. **Customer Dashboard** - Most used page
2. **Invoice List** - Core functionality
3. **Invoice View** - Important for customers
4. **Payment Create** - Critical flow
5. **Admin Dashboard** - For admins

### 8. Need Help?

- Check existing pages for patterns
- Review `resources/views/components/` for reusable components
- Check `app/Http/Controllers/` to see what data is passed to views
- Review routes in `routes/web.php`

### 9. Checklist for Each Page

- [ ] Responsive design (mobile, tablet, desktop)
- [ ] Dark mode support
- [ ] RTL support (Arabic)
- [ ] Loading states
- [ ] Error handling
- [ ] Success messages
- [ ] Empty states
- [ ] Accessibility (keyboard nav, ARIA labels)
- [ ] Translation keys used
- [ ] Consistent styling

---

**Happy Coding! 🎨**

