<?php

namespace Modules\Payment\Responses;

use Modules\Order\Entities\Order;
use Modules\Payment\GatewayResponse;
use Modules\Payment\ShouldRedirect;
use Modules\Payment\HasTransactionReference;

class CredablyResponse extends GatewayResponse implements ShouldRedirect, HasTransactionReference
{
    private $order;
    private $redirectUrl;
    private $reference;


    public function __construct(Order $order, string $redirectUrl = '', ?string $reference = null)
    {
        $this->order = $order;
        $this->redirectUrl = $redirectUrl;
        $this->reference = $reference ?: ('CRED-' . $order->id);
    }


    public function getOrderId()
    {
        return $this->order->id;
    }


    public function getRedirectUrl()
    {
        return $this->redirectUrl;
    }


    public function getTransactionReference()
    {
        return $this->reference;
    }
}
