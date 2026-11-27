<?php

namespace Modules\Payment\Responses;

use Modules\Order\Entities\Order;
use Modules\Payment\GatewayResponse;
use Modules\Payment\HasTransactionReference;

class WalletResponse extends GatewayResponse implements HasTransactionReference
{
    private $order;
    private $reference;


    public function __construct(Order $order, ?string $reference = null)
    {
        $this->order = $order;
        $this->reference = $reference ?: 'WALLET-' . $order->id . '-' . time();
    }


    public function getOrderId()
    {
        return $this->order->id;
    }


    public function getTransactionReference()
    {
        return $this->reference;
    }
}
