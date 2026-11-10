<?php

namespace Modules\Payment\Gateways;

use Exception;
use Illuminate\Http\Request;
use Modules\Order\Entities\Order;
use Modules\Payment\GatewayInterface;
use Modules\Payment\Responses\CreditDirectResponse;

class CreditDirect implements GatewayInterface
{
    public $label;
    public $description;


    public function __construct()
    {
        $this->label = setting('creditdirect_label');
        $this->description = setting('creditdirect_description');
    }


    public function purchase(Order $order, Request $request)
    {
        return new CreditDirectResponse($order);
    }


    public function complete(Order $order)
    {
        return new CreditDirectResponse($order);
    }


    /**
     * Sign the transaction using HMAC-SHA256.
     * Signature = HMAC_SHA256(sessionId + customerEmail + totalAmount, privateKey)
     */
    public static function signTransaction(string $sessionId, string $customerEmail, $totalAmount, string $privateKey): string
    {
        $message = $sessionId . $customerEmail . $totalAmount;
        return hash_hmac('sha256', $message, $privateKey);
    }


    /**
     * Generate a unique session ID of the given length.
     */
    public static function generateSessionId(int $length = 15): string
    {
        $characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
        $result = '';
        for ($i = 0; $i < $length; $i++) {
            $result .= $characters[random_int(0, strlen($characters) - 1)];
        }
        return $result;
    }
}

