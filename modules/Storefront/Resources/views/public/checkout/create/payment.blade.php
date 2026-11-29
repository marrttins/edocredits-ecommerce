<div class="payment-method">
    <h4 class="title">{{ trans('storefront::checkout.payment_method') }}</h4>

    <div class="payment-method-form">
        <div class="form-group">
            <template x-for="(gateway, name) in gateways">
                <div class="form-radio">
                    <input
                        type="radio"
                        name="payment_method"
                        :value="name"
                        :id="name"
                        x-model="form.payment_method"
                    >

                    <label :for="name" x-text="gateway.label"></label>

                    <span class="helper-text" x-text="gateway.description"></span>

                    <template x-if="name === 'wallet'">
                        <div class="wallet-checkout-info" style="margin-top: 8px; margin-bottom: 6px; padding: 10px 14px; background: #f0fdf4; border: 1px solid #bbf7d0; border-radius: 6px;" x-show="form.payment_method === 'wallet'">
                            <div style="display: flex; justify-content: space-between; align-items: center;">
                                <span><i class="las la-wallet" style="color: #16a34a; font-size: 18px;"></i> Available Wallet Balance:</span>
                                <strong style="color: #16a34a; font-size: 15px;">{{ auth()->check() ? auth()->user()->wallet_balance_money->format() : '₦0.00' }}</strong>
                            </div>
                            @if (auth()->check() && auth()->user()->wallet_balance < \Modules\Cart\Facades\Cart::total()->amount())
                                <div style="margin-top: 6px; font-size: 12px; color: #dc2626;">
                                    <i class="las la-exclamation-triangle"></i> Notice: Your wallet balance is less than the current order total.
                                </div>
                            @endif
                        </div>
                    </template>
                </div>
            </template>

            <template x-if="hasNoPaymentMethod">
                <span class="error-message">
                    {{ trans('storefront::checkout.no_payment_method') }}
                </span>
            </template>
        </div>
    </div>
</div>

@if (setting('stripe_enabled') && setting('stripe_integration_type') === 'embedded_form')
    <div x-cloak id="stripe-element" x-show="form.payment_method === 'stripe'">
        {{-- A Stripe Element will be mounted here dynamically. --}}
    </div>
@endif

<template x-if="shouldShowPaymentInstructions">
    <div class="payment-instructions">
        <h4 class="title">{{ trans('storefront::checkout.payment_instructions') }}</h4>

        <p x-html="paymentInstructions"></p>
    </div>
</template>
