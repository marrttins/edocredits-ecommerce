<?php

namespace Modules\Payment\Responses;

use Modules\Order\Entities\Order;
use Modules\Payment\GatewayResponse;
use Modules\Payment\HasTransactionReference;
use Modules\Payment\Gateways\CreditDirect;

class CreditDirectResponse extends GatewayResponse implements HasTransactionReference
{
    private $order;


    public function __construct(Order $order)
    {
        $this->order = $order;
    }


    public function getOrderId()
    {
        return $this->order->id;
    }


    public function getTransactionReference()
    {
        return request('checkoutTransactionId');
    }


    public function toArray()
    {
        $sessionId    = CreditDirect::generateSessionId(15);
        $publicKey    = setting('creditdirect_public_key');
        $privateKey   = setting('creditdirect_private_key');
        $totalAmount  = (int) round($this->order->total->convertToCurrentCurrency()->amount());
        $customerEmail = $this->order->customer_email;
        $customerPhone = $this->order->customer_phone;
        $isLive        = (bool) !setting('creditdirect_test_mode');

        // Build products array from order items
        $products = $this->order->products->map(function ($item) {
            $amount = $item->line_total instanceof \Modules\Support\Money
                ? (int) round($item->line_total->convertToCurrentCurrency()->amount())
                : (int) round($item->unit_price->convertToCurrentCurrency()->amount() * $item->qty);

            return [
                'productName'   => $item->name,
                'productAmount' => $amount,
                'productId'     => (string) $item->product_id,
            ];
        })->values()->toArray();

        // Credit Direct requirement: Total amount must equal sum of products
        $productsSum = array_sum(array_column($products, 'productAmount'));
        if ($productsSum > 0) {
            $totalAmount = $productsSum;
        }

        $signature = CreditDirect::signTransaction($sessionId, $customerEmail, $totalAmount, $privateKey);

        return [
            'orderId'       => $this->order->id,
            'publicKey'     => $publicKey,
            'signature'     => $signature,
            'sessionId'     => $sessionId,
            'totalAmount'   => $totalAmount,
            'customerEmail' => $customerEmail,
            'customerPhone' => $customerPhone,
            'isLive'        => $isLive,
            'products'      => $products,
            'privateKey'    => $privateKey, // sent so JS can re-sign on each popup open
        ];
    }
}

