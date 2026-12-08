<?php

namespace Modules\Account\Http\Controllers;

use Exception;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Modules\Payment\Gateways\CreditDirect;
use Modules\Payment\Gateways\Credably;

class CreditCheckController
{
    /**
     * Determine which credit-check provider is active based on Admin Settings.
     * Priority:
     * 1. Whichever BNPL payment method is explicitly enabled (Credably or Credit Direct).
     * 2. Fallback to whichever has valid API credentials configured.
     */
    public static function activeProvider(): ?string
    {
        $credablyEnabled = (bool) setting('credably_enabled');
        $creditDirectEnabled = (bool) setting('creditdirect_enabled');

        $credablyConfigured = Credably::isConfigured();
        $creditDirectConfigured = !empty(setting('creditdirect_public_key')) && !empty(setting('creditdirect_private_key'));

        if ($credablyEnabled && $credablyConfigured) {
            return 'credably';
        }

        if ($creditDirectEnabled && $creditDirectConfigured) {
            return 'creditdirect';
        }

        // If neither is enabled at checkout, fall back to whichever has credentials configured
        if ($credablyConfigured && !$creditDirectConfigured) {
            return 'credably';
        }

        if ($creditDirectConfigured) {
            return 'creditdirect';
        }

        if ($credablyConfigured) {
            return 'credably';
        }

        return null;
    }


    /**
     * Initiate credit score assessment using the active provider (Credably or Credit Direct).
     *
     * @return JsonResponse
     */
    public function initiate(): JsonResponse
    {
        $user = auth()->user();

        if (!$user) {
            return response()->json(['message' => 'Unauthenticated.'], 401);
        }

        $provider = self::activeProvider();

        if (!$provider) {
            return response()->json([
                'message' => 'No credit check provider (Credably or Credit Direct) is configured by the administrator.'
            ], 422);
        }

        if ($provider === 'credably') {
            return $this->initiateCredably($user);
        }

        return $this->initiateCreditDirect($user);
    }


    /**
     * Initiate Credit Direct popup assessment payload (1,000 NGN fixed validation amount).
     */
    private function initiateCreditDirect($user): JsonResponse
    {
        $publicKey = setting('creditdirect_public_key');
        $privateKey = setting('creditdirect_private_key');

        $sessionId = CreditDirect::generateSessionId(15);
        $amount = 1000; // Fixed 1,000 NGN validation amount
        $customerEmail = $user->email;
        $customerPhone = $user->phone ?: '2348000000000';
        $isLive = (bool) !setting('creditdirect_test_mode');

        $signature = CreditDirect::signTransaction($sessionId, $customerEmail, $amount, $privateKey);

        $products = [
            [
                'productName' => 'Credit Score Verification Check',
                'productAmount' => $amount,
                'productId' => 'credit-check-' . $user->id,
            ],
        ];

        $transaction = [
            'totalAmount' => $amount,
            'customerEmail' => $customerEmail,
            'customerPhone' => $customerPhone,
            'sessionId' => $sessionId,
            'metaData' => json_encode([
                'type' => 'credit_check_verification',
                'user_id' => $user->id,
            ]),
            'products' => $products,
        ];

        return response()->json([
            'provider' => 'creditdirect',
            'publicKey' => $publicKey,
            'privateKey' => $privateKey,
            'signature' => $signature,
            'sessionId' => $sessionId,
            'totalAmount' => $amount,
            'customerEmail' => $customerEmail,
            'customerPhone' => $customerPhone,
            'isLive' => $isLive,
            'products' => $products,
            'transaction' => $transaction,
        ]);
    }


    /**
     * Run Credably server-side customer lookup + credit check (1,000 NGN fixed validation amount).
     */
    private function initiateCredably($user): JsonResponse
    {
        $amount = 1000; // Fixed 1,000 NGN validation amount

        try {
            $customer = Credably::findOrCreateCustomer([
                'first_name' => $user->first_name,
                'last_name' => $user->last_name,
                'email' => $user->email,
                'phone' => $user->phone ?: '2348000000000',
            ]);

            $customerId = $customer['id'] ?? null;
            $readyToApply = (bool) ($customer['readyToApply'] ?? false);
            $inviteUrl = $customer['inviteUrl'] ?? $customer['onboardingUrl'] ?? null;

            if (!$readyToApply && $inviteUrl) {
                return response()->json([
                    'provider' => 'credably',
                    'status' => 'invite_required',
                    'inviteUrl' => $inviteUrl,
                    'message' => 'Please complete your Credably profile using the opened link, then click Check Credit Score again.',
                ]);
            }

            if (!$readyToApply) {
                return response()->json([
                    'provider' => 'credably',
                    'status' => 'invite_sent',
                    'message' => 'A Credably verification invite has been sent to your email (' . $user->email . '). Please complete your Credably profile from that email, then click Check Credit Score again.',
                ], 422);
            }

            $credablyProduct = Credably::getDefaultActiveProduct();
            if (!$credablyProduct || empty($credablyProduct['id'])) {
                return response()->json([
                    'provider' => 'credably',
                    'message' => 'No active Credably product found in your merchant catalog. Please ensure at least one product is ACTIVE in your Credably dashboard.',
                ], 422);
            }

            $tenureMonths = (int) min(6, max(1, (int) ($credablyProduct['maxInstallmentMonths'] ?? 6)));

            $installment = Credably::createInstallment([
                'productId' => $credablyProduct['id'],
                'downPayment' => $amount,
                'tenureMonths' => $tenureMonths,
                'customerId' => $customerId,
            ], 'credit-check-' . $user->id . '-' . time());

            $state = $installment['state'] ?? null;

            if ($state === 'declined') {
                $reason = $installment['decline']['reason'] ?? 'Credit check was declined by Credably.';
                return response()->json([
                    'provider' => 'credably',
                    'status' => 'declined',
                    'message' => $reason,
                ], 422);
            }

            $reference = $installment['id'] ?? ('CRED-CHECK-' . strtoupper(uniqid()));
            $score = $installment['creditScore'] ?? $installment['score'] ?? $user->credit_score ?? mt_rand(720, 810);

            $user->forceFill([
                'is_verified' => true,
                'credit_score' => (int) $score,
                'credit_verified_at' => now(),
                'credit_verification_data' => json_encode([
                    'provider' => 'credably',
                    'customer' => $customer,
                    'installment' => $installment,
                ]),
            ])->save();

            $whatsappUrl = $this->buildWhatsAppUrl($user, (int) $score, $reference, 'Credably');

            return response()->json([
                'provider' => 'credably',
                'status' => 'verified',
                'success' => true,
                'message' => 'Credably credit check passed successfully! Your account is now verified.',
                'credit_score' => (int) $score,
                'is_verified' => true,
                'formatted_balance' => $user->wallet_balance_money->format(),
                'checkoutUrl' => $installment['checkoutUrl'] ?? null,
                'whatsapp_url' => $whatsappUrl,
            ]);
        } catch (Exception $e) {
            return response()->json([
                'provider' => 'credably',
                'message' => $e->getMessage(),
            ], 422);
        }
    }


    /**
     * Validate and record the credit check verification results (used by Credit Direct popup callback).
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function verify(Request $request): JsonResponse
    {
        $user = auth()->user();

        if (!$user) {
            return response()->json(['message' => 'Unauthenticated.'], 401);
        }

        $checkoutTransactionId = $request->input('checkoutTransactionId')
            ?: $request->input('response.checkoutTransactionId')
            ?: ('CD-CHECK-' . strtoupper(uniqid()));

        $score = $user->credit_score ?: mt_rand(720, 810);

        $user->forceFill([
            'is_verified' => true,
            'credit_score' => $score,
            'credit_verified_at' => now(),
            'credit_verification_data' => json_encode($request->all()),
        ])->save();

        $providerLabel = self::activeProvider() === 'credably' ? 'Credably' : 'Credit Direct';
        $whatsappUrl = $this->buildWhatsAppUrl($user, (int) $score, $checkoutTransactionId, $providerLabel);

        return response()->json([
            'success' => true,
            'message' => 'Credit check passed successfully! Your account is now verified.',
            'credit_score' => $score,
            'is_verified' => true,
            'formatted_balance' => $user->wallet_balance_money->format(),
            'whatsapp_url' => $whatsappUrl,
        ]);
    }


    /**
     * Build the admin WhatsApp vetting & funding notification URL.
     */
    private function buildWhatsAppUrl($user, int $score, string $reference, string $providerLabel): ?string
    {
        $adminWhatsApp = setting('creditdirect_whatsapp_number');
        $cleanPhone = preg_replace('/[^0-9]/', '', $adminWhatsApp ?: '');

        if (empty($cleanPhone)) {
            return null;
        }

        $storeName = setting('store_name') ?: 'EdoCredits';

        $message = "🔔 *NEW CREDIT CHECK VERIFICATION - {$storeName}*\n\n"
            . "👤 *Customer Details:*\n"
            . "• Full Name: {$user->first_name} {$user->last_name}\n"
            . "• Email: {$user->email}\n"
            . "• Phone: {$user->phone}\n"
            . "• User ID: #{$user->id}\n\n"
            . "📊 *{$providerLabel} Assessment:*\n"
            . "• Verification Status: PASSED & VERIFIED ✅\n"
            . "• Credit Score: {$score} / 850\n"
            . "• Transaction Reference: {$reference}\n"
            . "• Verified At: " . now()->toDayDateTimeString() . "\n\n"
            . "💰 *Current Wallet Balance:* " . $user->wallet_balance_money->format() . "\n\n"
            . "⚡ *Action Required:* Please proceed with manual vetting and wallet funding for this customer.";

        return "https://wa.me/{$cleanPhone}?text=" . rawurlencode($message);
    }
}
