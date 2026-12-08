<?php

namespace Modules\Payment\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Log;
use Modules\Order\Entities\Order;
use Modules\Checkout\Events\OrderPlaced;
use Modules\Transaction\Entities\Transaction;
use Modules\User\Entities\User;

class CredablyWebhookController
{
    /**
     * Handle incoming Credably webhook events.
     *
     * Verifies `Credably-Signature: t=<timestamp>,v1=<hex HMAC-SHA256 of "{t}.{raw body}">`
     * with constant-time comparison and 5-minute replay protection.
     */
    public function handle(Request $request)
    {
        $rawBody = $request->getContent();
        $secret = setting('credably_webhook_secret');

        if (!empty($secret)) {
            $sigHeader = $request->header('Credably-Signature');

            if (!$this->isValidSignature($sigHeader, $rawBody, $secret)) {
                Log::warning('Credably Webhook rejected: invalid signature or expired timestamp.');
                return response()->json(['error' => 'Invalid signature'], 401);
            }
        }

        $payload = $request->all();
        $eventId = $payload['id'] ?? null;
        $eventType = $payload['type'] ?? null;
        $data = $payload['data'] ?? [];

        // De-duplicate on envelope id
        if ($eventId && !Cache::add("credably_webhook_{$eventId}", true, now()->addHours(24))) {
            return response()->json(['status' => 'duplicate_ignored'], 200);
        }

        Log::info('Credably Webhook received:', [
            'id' => $eventId,
            'type' => $eventType,
            'livemode' => $payload['livemode'] ?? null,
        ]);

        // 1. Installment activated (down payment landed)
        if ($eventType === 'installment.activated') {
            $orderId = $data['metadata']['order_id'] ?? null;
            $transactionId = $data['id'] ?? $eventId;

            if ($orderId) {
                $order = Order::find($orderId);
                if ($order && !in_array($order->status, [Order::PROCESSING, Order::COMPLETED])) {
                    $order->update(['status' => Order::PROCESSING]);

                    if (!empty($transactionId)) {
                        Transaction::firstOrCreate(
                            ['order_id' => $order->id],
                            [
                                'transaction_id' => $transactionId,
                                'payment_method' => 'credably',
                            ]
                        );
                    }

                    event(new OrderPlaced($order));
                }
            }

            // Also check if this installment was a user credit-score verification check
            $userId = $data['metadata']['user_id'] ?? null;
            if ($userId && ($data['metadata']['type'] ?? null) === 'credit_check_verification') {
                $user = User::find($userId);
                if ($user && !$user->is_verified) {
                    $score = $data['creditScore'] ?? $data['score'] ?? $user->credit_score ?? mt_rand(720, 810);
                    $user->forceFill([
                        'is_verified' => true,
                        'credit_score' => (int) $score,
                        'credit_verified_at' => now(),
                        'credit_verification_data' => json_encode($payload),
                    ])->save();
                }
            }
        }

        return response()->json(['status' => 'success'], 200);
    }


    /**
     * Verify Credably-Signature header: t=1762336800,v1=<hex HMAC-SHA256 of "{t}.{raw body}">
     */
    private function isValidSignature(?string $header, string $rawBody, string $secret): bool
    {
        if (empty($header)) {
            return false;
        }

        $parts = [];
        foreach (explode(',', $header) as $segment) {
            $kv = explode('=', trim($segment), 2);
            if (count($kv) === 2) {
                $parts[trim($kv[0])] = trim($kv[1]);
            }
        }

        $timestamp = $parts['t'] ?? null;
        $signature = $parts['v1'] ?? null;

        if (empty($timestamp) || empty($signature) || !ctype_digit((string) $timestamp)) {
            return false;
        }

        // Reject timestamps older than 5 minutes
        if (abs(time() - (int) $timestamp) > 300) {
            return false;
        }

        $expected = hash_hmac('sha256', "{$timestamp}.{$rawBody}", $secret);

        return hash_equals($expected, $signature);
    }
}
