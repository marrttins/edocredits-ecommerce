<?php

use Illuminate\Support\Facades\Route;

Route::get('checkout', 'CheckoutController@create')->name('checkout.create');
Route::post('checkout', 'CheckoutController@store')->name('checkout.store');

Route::any('checkout/{orderId}/complete', 'CheckoutCompleteController@store')
    ->name('checkout.complete.store')
    ->withoutMiddleware(\FleetCart\Http\Middleware\VerifyCsrfToken::class);
Route::get('checkout/complete', 'CheckoutCompleteController@show')->name('checkout.complete.show');

Route::get('checkout/{orderId}/payment-canceled', 'PaymentCanceledController@store')->name('checkout.payment_canceled.store');

Route::post('creditdirect/webhook', '\Modules\Payment\Http\Controllers\CreditDirectWebhookController@handle')
    ->name('creditdirect.webhook')
    ->withoutMiddleware(\FleetCart\Http\Middleware\VerifyCsrfToken::class);

Route::post('credably/webhook', '\Modules\Payment\Http\Controllers\CredablyWebhookController@handle')
    ->name('credably.webhook')
    ->withoutMiddleware(\FleetCart\Http\Middleware\VerifyCsrfToken::class);

