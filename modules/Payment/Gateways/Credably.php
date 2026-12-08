<?php

namespace Modules\Payment\Gateways;

use Exception;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Str;
use Modules\Order\Entities\Order;
use Modules\Payment\GatewayInterface;
use Modules\Payment\Responses\CredablyResponse;

class Credably implements GatewayInterface
{
    public const BASE_URL = 'https://api.credably.ng/v1';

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
     * Perform an authenticated server-side request to the Credably Merchant API.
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

        $client = Http::withHeaders($headers)->timeout(30);

        $response = match (strtoupper($method)) {
            'GET' => $client->get($url, $payload),
            'POST' => $client->post($url, $payload),
            'PUT' => $client->put($url, $payload),
            'PATCH' => $client->patch($url, $payload),
            'DELETE' => $client->delete($url, $payload),
            default => throw new Exception("Unsupported HTTP method: {$method}"),
        };

        $body = $response->json() ?: [];

        if ($response->failed()) {
            $code = $body['code'] ?? 'API_ERROR';
            $message = $body['message'] ?? ('Credably API request failed with HTTP ' . $response->status());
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
     * Look up an existing Credably customer or create a new one.
     */
    public static function findOrCreateCustomer(array $customer): array
    {
        $lookupPayload = array_filter([
            'email' => $customer['email'] ?? null,
            'phone' => $customer['phone'] ?? null,
        ]);

        try {
            $lookup = self::apiRequest('POST', '/customers/lookup', $lookupPayload, 'lookup-' . md5(json_encode($lookupPayload) . '-' . floor(time() / 60)));
            if (!empty($lookup['data']['id'])) {
                return $lookup['data'];
            }
        } catch (Exception $e) {
            // If sandbox restriction or auth error, rethrow immediately
            if (str_contains($e->getMessage(), 'NOT_AVAILABLE_IN_SANDBOX') || str_contains($e->getMessage(), 'INSUFFICIENT_SCOPE')) {
                throw $e;
            }
            // Otherwise fall through to create customer
        }

        $createPayload = array_filter([
            'firstName' => $customer['first_name'] ?? 'Customer',
            'lastName' => $customer['last_name'] ?? 'User',
            'email' => $customer['email'] ?? null,
            'phone' => $customer['phone'] ?? null,
        ]);

        $created = self::apiRequest(
            'POST',
            '/customers',
            $createPayload,
            'create-cust-' . md5(($customer['email'] ?? '') . '-' . date('YmdH'))
        );

        return $created['data'];
    }


    /**
     * Initiate a Credably installment / credit check request.
     */
    public static function createInstallment(array $payload, ?string $idempotencyKey = null): array
    {
        $res = self::apiRequest('POST', '/installments', $payload, $idempotencyKey);

        return $res['data'];
    }


    /**
     * Confirm a Credably installment to obtain the hosted checkoutUrl.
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

        $totalAmount = (float) round($order->total->convertToCurrentCurrency()->amount(), 2);
        $firstProduct = $order->products->first();

        $installment = self::createInstallment([
            'customerId' => $customerId,
            'amount' => $totalAmount,
            'totalAmount' => $totalAmount,
            'downPayment' => 0,
            'productName' => $firstProduct ? $firstProduct->name : ('Order #' . $order->id),
            'reference' => 'ORDER-' . $order->id,
            'metadata' => [
                'order_id' => $order->id,
                'customer_email' => $order->customer_email,
            ],
            'callbackUrl' => route('checkout.complete.store', [
                'orderId' => $order->id,
                'paymentMethod' => 'credably',
            ]),
        ], 'order-' . $order->id . '-' . time());

        $state = $installment['state'] ?? null;

        if ($state === 'declined') {
            $reason = $installment['decline']['reason'] ?? 'Your Credably installment application was declined.';
            $minDown = $installment['decline']['minimumDownPayment'] ?? null;
            if ($minDown) {
                $reason .= " Minimum down payment required: {$minDown}.";
            }
            throw new Exception($reason);
        }

        $installmentId = $installment['id'] ?? ('CRED-' . $order->id);
        $checkoutUrl = $installment['checkoutUrl'] ?? null;

        if (!$checkoutUrl && !empty($installment['id']) && !empty($installment['options'])) {
            $firstOption = $installment['options'][0] ?? [];
            $confirmed = self::confirmInstallment($installment['id'], [
                'optionId' => $firstOption['id'] ?? null,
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
