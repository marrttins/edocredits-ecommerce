<?php

namespace Modules\User\Entities;

use Modules\Support\Money;
use Modules\Support\Eloquent\Model;

class WalletTransaction extends Model
{
    protected $fillable = [
        'user_id',
        'type',
        'amount',
        'balance_after',
        'reference',
        'description',
    ];

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function getAmountAttribute($amount)
    {
        return Money::inDefaultCurrency($amount);
    }

    public function getBalanceAfterAttribute($balanceAfter)
    {
        return Money::inDefaultCurrency($balanceAfter);
    }
}
