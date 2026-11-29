<?php

namespace Modules\Payment\Gateways;

use Exception;
use Illuminate\Http\Request;
use Modules\Order\Entities\Order;
use Modules\Payment\GatewayInterface;
use Modules\Payment\Responses\WalletResponse;

class Wallet implements GatewayInterface
{
    public $label;
    public $description;


    public function __construct()
    {
        $this->label = setting('wallet_label') ?: 'User Wallet';
        $this->description = setting('wallet_description') ?: 'Pay using your wallet balance.';
    }


    public function purchase(Order $order, Request $request)
    {
        $user = $order->customer ?: auth()->user();

        if (!$user) {
            throw new Exception('Please log in to your account to pay with wallet.');
        }

        $orderTotal = $order->total->amount();
        if ($user->wallet_balance < $orderTotal) {
            $formattedBalance = $user->wallet_balance_money->format();
            $formattedTotal = $order->total->format();
            throw new Exception("Insufficient wallet balance ({$formattedBalance}). Order total is {$formattedTotal}. Please fund your wallet or choose another payment method.");
        }

        return new WalletResponse($order);
    }


    public function complete(Order $order)
    {
        $user = $order->customer ?: auth()->user();

        if (!$user) {
            throw new Exception('User not authenticated.');
        }

        $orderTotal = $order->total->amount();
        if ($user->wallet_balance < $orderTotal) {
            throw new Exception('Insufficient wallet balance to complete transaction.');
        }

        $reference = 'WALLET-' . $order->id . '-' . time();
        $user->debitWallet($orderTotal, "Payment for Order #{$order->id}", $reference);

        return new WalletResponse($order, $reference);
    }
}
