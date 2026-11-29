@extends('storefront::public.layout')

@section('breadcrumb')
    @if (request()->routeIs('account.dashboard.index'))
        <li class="active">{{ trans('storefront::account.pages.my_account') }}</li>
    @else
        <li><a href="{{ route('account.dashboard.index') }}">{{ trans('storefront::account.pages.my_account') }}</a></li>
    @endif

    @yield('account_breadcrumb')
@endsection

@section('content')
    <section class="account-wrap">
        <div class="container">
            <div class="account-wrap-inner">
                <div class="account-left">
                    @auth
                        <div class="account-sidebar-card" style="padding: 16px; margin-bottom: 20px; background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 10px;">
                            <div style="font-weight: 700; font-size: 15px; color: #0f172a; margin-bottom: 2px; display: flex; align-items: center; justify-content: space-between;">
                                <span>{{ auth()->user()->full_name }}</span>
                                @if (auth()->user()->is_verified)
                                    <span title="Credit Direct Verified" style="color: #10b981; font-size: 18px;">
                                        <i class="las la-check-circle"></i>
                                    </span>
                                @endif
                            </div>
                            <div style="font-size: 12px; color: #64748b; margin-bottom: 12px; word-break: break-all;">
                                {{ auth()->user()->email }}
                            </div>

                            <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 8px; padding: 10px 12px; margin-bottom: 10px;">
                                <div style="font-size: 11px; text-transform: uppercase; color: #64748b; font-weight: 600; letter-spacing: 0.5px;">
                                    Wallet Balance
                                </div>
                                <div style="font-size: 18px; font-weight: 800; color: #1e3a8a;">
                                    {{ auth()->user()->wallet_balance_money->format() }}
                                </div>
                            </div>

                            <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 8px; padding: 10px 12px; display: flex; justify-content: space-between; align-items: center;">
                                <div>
                                    <div style="font-size: 11px; text-transform: uppercase; color: #64748b; font-weight: 600; letter-spacing: 0.5px;">
                                        Credit Score
                                    </div>
                                    <div style="font-size: 16px; font-weight: 800; color: {{ auth()->user()->is_verified ? '#10b981' : '#f59e0b' }};">
                                        {{ auth()->user()->is_verified ? (auth()->user()->credit_score . ' / 850') : 'Unverified' }}
                                    </div>
                                </div>
                                <div>
                                    @if (auth()->user()->is_verified)
                                        <span style="background: #d1fae5; color: #065f46; font-size: 11px; font-weight: 600; padding: 3px 8px; border-radius: 12px; display: inline-flex; align-items: center; gap: 3px;">
                                            <i class="las la-check"></i> Passed
                                        </span>
                                    @else
                                        <span style="background: #fef3c7; color: #92400e; font-size: 11px; font-weight: 600; padding: 3px 8px; border-radius: 12px;">
                                            Pending
                                        </span>
                                    @endif
                                </div>
                            </div>
                        </div>
                    @endauth

                    <ul class="account-sidebar list-inline d-flex flex-column">
                        <li class="{{ request()->routeIs('account.dashboard.index') ? 'active' : '' }}">
                            <a href="{{ route('account.dashboard.index') }}">
                                <i class="las la-tachometer-alt"></i>

                                {{ trans('storefront::account.pages.dashboard') }}
                            </a>
                        </li>

                        <li class="{{ request()->routeIs('account.orders.index') ? 'active' : '' }}">
                            <a href="{{ route('account.orders.index') }}">
                                <i class="las la-cart-arrow-down"></i>

                                {{ trans('storefront::account.pages.my_orders') }}
                            </a>
                        </li>

                        <li class="{{ request()->routeIs('account.downloads.index') ? 'active' : '' }}">
                            <a href="{{ route('account.downloads.index') }}">
                                <i class="las la-download"></i>

                                {{ trans('storefront::account.pages.my_downloads') }}
                            </a>
                        </li>

                        <li class="{{ request()->routeIs('account.wishlist.index') ? 'active' : '' }}">
                            <a href="{{ route('account.wishlist.index') }}">
                                <i class="lar la-heart"></i>

                                {{ trans('storefront::account.pages.my_wishlist') }}

                                <span class="count" x-text="$store.state.wishlistCount"></span>
                            </a>
                        </li>

                        <li class="{{ request()->routeIs('account.reviews.index') ? 'active' : '' }}">
                            <a href="{{ route('account.reviews.index') }}">
                                <i class="las la-comment"></i>

                                {{ trans('storefront::account.pages.my_reviews') }}
                            </a>
                        </li>

                        <li class="{{ request()->routeIs('account.addresses.index') ? 'active' : '' }}">
                            <a href="{{ route('account.addresses.index') }}">
                                <i class="las la-address-book"></i>

                                {{ trans('storefront::account.pages.my_addresses') }}
                            </a>
                        </li>

                        <li class="{{ request()->routeIs('account.profile.edit') ? 'active' : '' }}">
                            <a href="{{ route('account.profile.edit') }}">
                                <i class="las la-user-circle"></i>

                                {{ trans('storefront::account.pages.my_profile') }}
                            </a>
                        </li>

                        <li>
                            <a href="{{ route('logout') }}">
                                <i class="las la-sign-out-alt"></i>

                                {{ trans('storefront::account.pages.logout') }}
                            </a>
                        </li>
                    </ul>
                </div>

                <div class="account-right">
                    <div class="panel-wrap">
                        @yield('panel')
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection

@push('globals')
    @vite([
        'modules/Storefront/Resources/assets/public/sass/pages/account/main.scss'
    ])
@endpush
