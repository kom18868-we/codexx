<?php

return [
    /*
    |--------------------------------------------------------------------------
    | Duplicate Invoice Prevention
    |--------------------------------------------------------------------------
    |
    | Configuration for duplicate invoice detection and prevention.
    |
    */

    /**
     * Enable duplicate invoice prevention
     */
    'duplicate_prevention_enabled' => env('INVOICE_DUPLICATE_PREVENTION', true),

    /**
     * Fields to check when detecting duplicates
     * Options: 'user_id', 'service_provider_id', 'title', 'total_amount', 'description'
     */
    'duplicate_check_fields' => [
        'user_id',
        'service_provider_id',
        'title',
        'total_amount',
    ],

    /**
     * Time window (in days) to check for duplicates
     * Set to 0 to check all time
     * Set to null to disable time window check
     */
    'duplicate_check_time_window' => env('INVOICE_DUPLICATE_TIME_WINDOW', 30),

    /**
     * Allow duplicate if invoice is cancelled
     */
    'allow_duplicate_if_cancelled' => true,

    /**
     * Allow duplicate if invoice is paid
     */
    'allow_duplicate_if_paid' => false,
];

