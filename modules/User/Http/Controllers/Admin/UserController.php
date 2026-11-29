<?php

namespace Modules\User\Http\Controllers\Admin;

use Illuminate\Http\Response;
use Modules\User\Entities\User;
use Modules\Admin\Traits\HasCrudActions;
use Modules\User\Http\Requests\SaveUserRequest;
use Cartalyst\Sentinel\Laravel\Facades\Activation;

class UserController
{
    use HasCrudActions;

    /**
     * Model for the resource.
     *
     * @var string
     */
    protected $model = User::class;

    /**
     * Label of the resource.
     *
     * @var string
     */
    protected $label = 'user::users.user';

    /**
     * View path of the resource.
     *
     * @var string
     */
    protected $viewPath = 'user::admin.users';

    /**
     * Form requests for the resource.
     *
     * @var array|string
     */
    protected $validation = SaveUserRequest::class;


    /**
     * Store a newly created resource in storage.
     *
     * @param SaveUserRequest $request
     *
     * @return Response
     */
    public function store(SaveUserRequest $request)
    {
        $request->merge(['password' => bcrypt($request->password)]);

        $user = User::create($request->all());

        $user->roles()->attach($request->roles);

        Activation::complete($user, Activation::create($user)->code);

        return redirect()->route('admin.users.index')
            ->withSuccess(trans('admin::messages.resource_created', ['resource' => trans('user::users.user')]));
    }


    /**
     * Update the specified resource in storage.
     *
     * @param int $id
     * @param SaveUserRequest $request
     *
     * @return Response
     */
    public function update($id, SaveUserRequest $request)
    {
        $user = User::findOrFail($id);

        if (is_null($request->password)) {
            unset($request['password']);
        } else {
            $request->merge(['password' => bcrypt($request->password)]);
        }

        $oldBalance = $user->wallet_balance;
        $isVerified = $request->boolean('is_verified');

        $data = $request->all();
        $data['phone'] = $request->input('phone') ?? '';
        $data['wallet_balance'] = $request->filled('wallet_balance') ? (float) $request->input('wallet_balance') : 0;
        $data['credit_score'] = $request->filled('credit_score') ? (int) $request->input('credit_score') : null;
        $data['is_verified'] = $isVerified;

        if ($isVerified && is_null($user->credit_verified_at)) {
            $data['credit_verified_at'] = now();
        } elseif (!$isVerified) {
            $data['credit_verified_at'] = null;
        }

        $user->update($data);

        if ((float) $data['wallet_balance'] != (float) $oldBalance) {
            $diff = (float) $data['wallet_balance'] - (float) $oldBalance;
            $type = $diff > 0 ? 'credit' : 'debit';
            $user->walletTransactions()->create([
                'type' => $type,
                'amount' => abs($diff),
                'balance_after' => $user->wallet_balance,
                'reference' => 'ADMIN-ADJUST-' . time(),
                'description' => 'Wallet balance adjustment by Administrator',
            ]);
        }

        $user->roles()->sync($request->roles);

        if (!Activation::completed($user) && $request->activated === '1') {
            Activation::complete($user, Activation::create($user)->code);
        }

        if (Activation::completed($user) && $request->activated === '0') {
            Activation::remove($user);
        }

        return redirect()->route('admin.users.index')
            ->withSuccess(trans('admin::messages.resource_updated', ['resource' => trans('user::users.user')]));
    }
}
