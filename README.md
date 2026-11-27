# EdoCredits eCommerce

> Modern Laravel & Vue-powered eCommerce platform with Credit Direct (BNPL) payment gateway integration.

## 📌 Overview

**EdoCredits** is a full-featured eCommerce and Buy Now, Pay Later (BNPL) store solution built on top of Laravel. It includes multi-currency support, custom storefront sections, order lifecycle management, and a complete checkout integration with **Credit Direct**.

## ✨ Features

- **Credit Direct BNPL Integration**:
  - Secure HMAC-SHA256 request signing on the server.
  - Interactive popup checkout widget via Credit Direct `Connect` SDK.
  - Dynamic session ID and payload generation per transaction.
  - Webhook listener for `Checkout_Customer_Payment_Completed` & `Checkout_Merchant_Payment_Completed` events.
  - Admin-configurable WhatsApp notification number for credit vetting.
- **Credit Check Score & Verification**:
  - Interactive Credit Check popup on the customer dashboard and profile powered by Credit Direct Connect API.
  - Verified checkmark badge and credit score display on user profile.
  - Automated WhatsApp notification with customer profile and verification reference dispatched to admin for manual vetting and funding.
- **User Wallet System**:
  - Wallet balance display and transaction ledger for each customer.
  - Administrator can view, credit, and debit any customer's wallet balance directly from the admin panel (`/admin/users/{id}/edit`).
  - Audit trail of wallet balance adjustments.
- **Wallet Payment Gateway**:
  - Seamless checkout option using customer wallet balance.
  - Real-time balance verification and instant order completion.
- **Enforced Authentication for Checkout**:
  - Registration or login required before accessing the checkout process.
- **Admin Gateway Settings**:
  - Configurable Test Mode / Live Mode.
  - Public & Private API Keys management.
  - WhatsApp notification number configuration.
  - One-click Webhook URL copy directly from the dashboard.
- **Enhanced Checkout**:
  - Compulsory customer email & phone validation for both guest and authenticated users.
- **Dynamic Storefront**:
  - Featured product tabs, grid sections, sliders, and categories.
  - Real-time cart calculation and stock tracking.
- **Multi-Currency & Localized**:
  - Multi-currency conversions (e.g. NGN, USD).
- **Progressive Web App (PWA)** ready.

## 🛠 Tech Stack

- **Backend**: PHP 8.2+, Laravel 10+, MySQL / MariaDB
- **Frontend**: Blade, Vue.js, Alpine.js, Sass, Vite
- **Payments**: Credit Direct BNPL, Paystack, Stripe, PayPal, Flutterwave

## 🚀 Getting Started

### Prerequisites

- PHP >= 8.2 with `exif`, `gd`, `pdo_mysql`, `mbstring`, `curl`, `fileinfo` extensions enabled
- MySQL / MariaDB
- Node.js & npm
- Composer

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/marrttins/edocredits-ecommerce.git
   cd edocredits-ecommerce
   ```

2. **Install PHP and Node dependencies:**
   ```bash
   composer install
   npm install
   ```

3. **Configure Environment:**
   ```bash
   cp .env.example .env
   php artisan key:generate
   ```
   Update your database credentials and `APP_URL` in `.env`.

4. **Run Migrations & Seeders:**
   ```bash
   php artisan migrate
   ```

5. **Build Assets:**
   ```bash
   npm run build
   ```

6. **Storage Link:**
   ```bash
   php artisan storage:link
   ```

## 💳 Credit Direct Configuration

1. Log in to the Admin Panel (`/admin`).
2. Go to **Settings → Payment Methods → Credit Direct** (`/admin/settings?tab=creditdirect`).
3. Enable Credit Direct, choose Test Mode (Sandbox) or Live, and paste your **Public Key** and **Private Key** from your dedicated Merchant Portal.
4. Copy the auto-generated **Webhook URL** and configure it in your Credit Direct portal:
   ```
   https://yourdomain.com/creditdirect/webhook
   ```

## 📄 License

This project is licensed under the MIT License.

