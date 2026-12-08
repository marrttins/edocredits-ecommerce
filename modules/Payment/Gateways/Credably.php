<?php

namespace Modules\Payment\Gateways;

use Exception;
use Illuminate\Http\Client\ConnectionException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Str;
use Modules\Order\Entities\Order;
use Modules\Payment\GatewayInterface;
use Modules\Payment\Responses\CredablyResponse;

class Credably implements GatewayInterface
{
    public const BASE_URL = 'https://api.credably.ng/v1';

    /**
     * Cloudflare edge fallback IPs for api.credably.ng in case local ISP DNS resolves to an unreachable edge.
     */
    private const FALLBACK_EDGE_IPS = [
        '104.21.91.206',
        '188.114.97.6',
    ];

    public $label;
    public $description;


    public function __construct()
    {
        $this->label = setting('credably_label') ?: 'Credably';
        $this->description = setting('credably_description') ?: 'Buy Now, Pay Later in flexible installments with Credably.';
    }


    /**
     * Get the active Credably API key (test or live; both share the same base URL).
     */
    public static function getApiKey(): ?string
    {
        $isTestMode = (bool) setting('credably_test_mode');

        if ($isTestMode) {
            return setting('credably_test_api_key') ?: setting('credably_live_api_key');
        }

        return setting('credably_live_api_key') ?: setting('credably_test_api_key');
    }


    /**
     * Check if Credably has an API key configured.
     */
    public static function isConfigured(): bool
    {
        return !empty(self::getApiKey());
    }


    /**
     * Normalize a phone number to E.164 format (Nigeria-first default +234).
     */
    public static function formatPhoneE164(?string $phone): string
    {
        $raw = preg_replace('/[^\d+]/', '', (string) $phone);

        if (empty($raw)) {
            return '+2348000000000';
        }

        if (str_starts_with($raw, '+')) {
            return $raw;
        }

        if (str_starts_with($raw, '234')) {
            return '+' . $raw;
        }

        if (str_starts_with($raw, '0') && strlen($raw) === 11) {
            return '+234' . substr($raw, 1);
        }

        return '+234' . ltrim($raw, '0');
    }


    /**
     * Perform an authenticated server-side request to the Credably Merchant API.
     * Automatically falls back to healthy Cloudflare edge IPs if local DNS times out.
     *
     * @param string $method
     * @param string $path
     * @param array $payload
     * @param string|null $idempotencyKey
     * @return array
     * @throws Exception
     */
    public static function apiRequest(string $method, string $path, array $payload = [], ?string $idempotencyKey = null): array
    {
        $apiKey = self::getApiKey();

        if (empty($apiKey)) {
            throw new Exception('Credably API key is not configured. Please add your Test or Live API key in Admin Settings → Credably.');
        }

        $url = rtrim(self::BASE_URL, '/') . '/' . ltrim($path, '/');

        $headers = [
            'Authorization' => 'Bearer ' . $apiKey,
            'X-API-Key' => $apiKey,
            'Accept' => 'application/json',
            'Content-Type' => 'application/json',
        ];

        if (strtoupper($method) === 'POST') {
            $headers['Idempotency-Key'] = $idempotencyKey ?: (string) Str::uuid();
        }

        $response = self::sendWithFallback($method, $url, $headers, $payload);
        $body = $response->json() ?: [];

        if ($response->failed()) {
            $code = $body['code'] ?? 'API_ERROR';
            $message = $body['message'] ?? ('Credably API request failed with HTTP ' . $response->status());
            if (is_array($message)) {
                $message = implode('; ', $message);
            }
            $requestId = $body['requestId'] ?? $response->header('X-Request-Id');

            if ($code === 'NOT_AVAILABLE_IN_SANDBOX') {
                throw new Exception(
                    'Credably Sandbox Restriction (403 NOT_AVAILABLE_IN_SANDBOX): Customers and installments are live-only on Credably. Switch off Test Mode and enter your ck_live_ key in Admin Settings → Credably once your merchant account is approved.'
                );
            }

            if ($code === 'INSUFFICIENT_SCOPE') {
                throw new Exception("Credably API key is missing required permissions ({$code}): {$message}");
            }

            if ($response->status() === 429) {
                throw new Exception('Credably rate limit exceeded. Please wait a moment and try again.');
            }

            $suffix = $requestId ? " (Request ID: {$requestId})" : '';
            throw new Exception("{$message}{$suffix}");
        }

        return [
            'status' => $response->status(),
            'environment' => $response->header('X-Credably-Environment'),
            'data' => $body['data'] ?? $body,
            'raw' => $body,
        ];
    }


    /**
     * Send HTTP request with automatic Cloudflare edge IP fallback on cURL connect timeout.
     */
    private static function sendWithFallback(string $method, string $url, array $headers, array $payload)
    {
        $attempts = array_merge([null], self::FALLBACK_EDGE_IPS);
        $lastException = null;

        foreach ($attempts as $fallbackIp) {
            $options = [];
            if ($fallbackIp !== null) {
                $options['curl'] = [
                    CURLOPT_RESOLVE => ["api.credably.ng:443:{$fallbackIp}"],
                ];
            }

            // On local XAMPP with skewed system clock or missing CA bundle, avoid false cert failures on fallback
            if (app()->environment('local') || str_contains((string) config('app.url'), 'localhost')) {
                $options['verify'] = false;
            }

            try {
                $client = Http::withHeaders($headers)
                    ->withOptions($options)
                    ->connectTimeout(6)
                    ->timeout(25);

                return match (strtoupper($method)) {
                    'GET' => $client->get($url, $payload),
                    'POST' => $client->post($url, $payload),
                    'PUT' => $client->put($url, $payload),
                    'PATCH' => $client->patch($url, $payload),
                    'DELETE' => $client->delete($url, $payload),
                    default => throw new Exception("Unsupported HTTP method: {$method}"),
                };
            } catch (ConnectionException $e) {
                $lastException = $e;
                continue;
            }
        }

        throw $lastException ?: new Exception('Unable to connect to Credably API.');
    }


    /**
     * Fetch the first active, financing-enabled product in the merchant's Credably catalog.
     */
    public static function getDefaultActiveProduct(): ?array
    {
        $cacheKey = 'credably_default_product_' . md5((string) self::getApiKey());

        return Cache::remember($cacheKey, now()->addMinutes(10), function () {
            $res = self::apiRequest('GET', '/products', ['page' => 1, 'limit' => 20]);
            $products = is_array($res['data']) ? $res['data'] : [];

            foreach ($products as $product) {
                if (($product['status'] ?? '') === 'ACTIVE' && ($product['financingEnabled'] ?? true)) {
                    return $product;
                }
            }

            return $products[0] ?? null;
        });
    }


    /**
     * Look up an existing Credably customer by E.164 phone, or create a new one.
     * Matches V1CustomerLookupDto & CreateCustomerDto from Credably OAS 3.0.
     */
    public static function findOrCreateCustomer(array $customer): array
    {
        $e164Phone = self::formatPhoneE164($customer['phone'] ?? null);

        try {
            $lookup = self::apiRequest(
                'POST',
                '/customers/lookup',
                ['phone' => $e164Phone],
                'lookup-' . md5($e164Phone . '-' . floor(time() / 60))
            );
            if (!empty($lookup['data']['id'])) {
                return $lookup['data'];
            }
        } catch (Exception $e) {
            if (str_contains($e->getMessage(), 'NOT_AVAILABLE_IN_SANDBOX') || str_contains($e->getMessage(), 'INSUFFICIENT_SCOPE')) {
                throw $e;
            }
            // Not found or lookup miss -> proceed to POST /v1/customers
        }

        $createPayload = [
            'firstName' => trim((string) ($customer['first_name'] ?? '')) ?: 'Customer',
            'lastName' => trim((string) ($customer['last_name'] ?? '')) ?: 'User',
            'dateOfBirth' => !empty($customer['date_of_birth']) ? $customer['date_of_birth'] : '1995-01-01',
            'email' => strtolower(trim((string) ($customer['email'] ?? ''))),
            'phone' => $e164Phone,
        ];

        $created = self::apiRequest(
            'POST',
            '/customers',
            $createPayload,
            'create-cust-' . md5($createPayload['email'] . '-' . $e164Phone . '-' . date('YmdH'))
        );

        return $created['data'];
    }


    /**
     * Initiate a Credably installment / credit check request (V1CreateInstallmentDto).
     */
    public static function createInstallment(array $payload, ?string $idempotencyKey = null): array
    {
        $res = self::apiRequest('POST', '/installments', $payload, $idempotencyKey);

        return $res['data'];
    }


    /**
     * Confirm a Credably installment to obtain the hosted checkoutUrl (V1ConfirmInstallmentDto).
     */
    public static function confirmInstallment(string $installmentId, array $payload = [], ?string $idempotencyKey = null): array
    {
        $res = self::apiRequest('POST', "/installments/{$installmentId}/confirm", $payload, $idempotencyKey);

        return $res['data'];
    }


    public function purchase(Order $order, Request $request)
    {
        $customer = self::findOrCreateCustomer([
            'first_name' => $order->customer_first_name,
            'last_name' => $order->customer_last_name,
            'email' => $order->customer_email,
            'phone' => $order->customer_phone,
        ]);

        $customerId = $customer['id'] ?? null;
        $readyToApply = (bool) ($customer['readyToApply'] ?? false);
        $inviteUrl = $customer['inviteUrl'] ?? $customer['onboardingUrl'] ?? null;

        if (!$readyToApply && $inviteUrl) {
            return new CredablyResponse($order, $inviteUrl, $customerId);
        }

        $credablyProduct = self::getDefaultActiveProduct();
        if (!$credablyProduct || empty($credablyProduct['id'])) {
            throw new Exception('No active Credably catalog product found. Please add an active product in your Credably Merchant Dashboard.');
        }

        $totalAmount = (float) round($order->total->convertToCurrentCurrency()->amount(), 2);
        $minPercent = (float) ($credablyProduct['minDownPaymentPercent'] ?? 30);
        $productPrice = (float) ($credablyProduct['price'] ?? $totalAmount);
        $downPayment = (int) ceil($productPrice * ($minPercent / 100));
        $tenureMonths = (int) min(6, max(1, (int) ($credablyProduct['maxInstallmentMonths'] ?? 6)));

        $installment = self::createInstallment([
            'productId' => $credablyProduct['id'],
            'downPayment' => $downPayment,
            'tenureMonths' => $tenureMonths,
            'customerId' => $customerId,
        ], 'order-' . $order->id . '-' . time());

        $state = $installment['state'] ?? null;

        if ($state === 'declined') {
            $reason = $installment['decline']['reason'] ?? 'Your Credably installment application was declined.';
            $minDown = $installment['decline']['minimumDownPayment'] ?? null;
            if ($minDown) {
                $reason .= " Minimum down payment required: NGN " . number_format($minDown) . ".";
            }
            throw new Exception($reason);
        }

        $installmentId = $installment['id'] ?? ('CRED-' . $order->id);
        $checkoutUrl = $installment['checkoutUrl'] ?? null;

        if (!$checkoutUrl && !empty($installment['id'])) {
            $firstOption = $installment['options'][0] ?? [];
            $confirmed = self::confirmInstallment($installment['id'], [
                'tenureMonths' => (int) ($firstOption['tenureMonths'] ?? $tenureMonths),
                'paymentInterval' => $firstOption['paymentInterval'] ?? 'WEEKLY',
            ], 'confirm-order-' . $order->id . '-' . time());

            $checkoutUrl = $confirmed['checkoutUrl'] ?? null;
        }

        if (!$checkoutUrl) {
            throw new Exception('Credably did not return a checkout URL for this installment. Current state: ' . ($state ?: 'unknown'));
        }

        return new CredablyResponse($order, $checkoutUrl, $installmentId);
    }


    public function complete(Order $order)
    {
        $reference = request('reference') ?: request('installmentId') ?: ('CRED-' . $order->id);

        return new CredablyResponse($order, '', $reference);
    }
}
