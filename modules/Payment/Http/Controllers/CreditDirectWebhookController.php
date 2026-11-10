<?php

namespace Modules\Payment\Http\Controllers;

use Exception;
use Illuminate\Http\Request;
use Illuminate\Http\Response;
use Modules\Order\Entities\Order;
use Modules\Payment\Facades\Gateway;
use Modules\Checkout\Events\OrderPlaced;
use Modules\Transaction\Entities\Transaction;
use Illuminate\Support\Facades\Log;

class CreditDirectWebhookController
{
    /**
     * Handle incoming Credit Direct webhook notification.
     *
     * @param Request $request
     * @return Response
     */
    public function handle(Request $request)
    {
        $payload = $request->all();
        Log::info('Credit Direct Webhook received:', $payload);

        $eventType = $request->input('eventType');
        $transactionId = $request->input('checkoutTransactionId');
        $orderId = $request->input('metaData');

        // Check if event is customer payment or merchant payment completed
        if (in_array($eventType, ['Checkout_Customer_Payment_Completed', 'Checkout_Merchant_Payment_Completed'])) {
            if ($orderId) {
                $order = Order::find($orderId);
                if ($order && $order->status !== Order::PROCESSING && $order->status !== Order::COMPLETED) {
                    $order->update(['status' => Order::PROCESSING]);
                    
                    if (!empty($transactionId)) {
                        Transaction::create([
                            'order_id' => $order->id,
                            'transaction_id' => $transactionId,
                            'payment_method' => 'creditdirect',
                        ]);
                    }

                    event(new OrderPlaced($order));
                }
            }
        }

        return response()->json(['status' => 'success'], 200);
    }
}

