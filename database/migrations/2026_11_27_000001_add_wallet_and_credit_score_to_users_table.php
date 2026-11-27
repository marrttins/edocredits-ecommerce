<?php

use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Database\Migrations\Migration;

return new class extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('users', function (Blueprint $table) {
            if (!Schema::hasColumn('users', 'wallet_balance')) {
                $table->decimal('wallet_balance', 18, 4)->default(0)->after('phone');
            }
            if (!Schema::hasColumn('users', 'credit_score')) {
                $table->integer('credit_score')->nullable()->after('wallet_balance');
            }
            if (!Schema::hasColumn('users', 'is_verified')) {
                $table->boolean('is_verified')->default(false)->after('credit_score');
            }
            if (!Schema::hasColumn('users', 'credit_verified_at')) {
                $table->timestamp('credit_verified_at')->nullable()->after('is_verified');
            }
            if (!Schema::hasColumn('users', 'credit_verification_data')) {
                $table->text('credit_verification_data')->nullable()->after('credit_verified_at');
            }
        });

        Schema::create('wallet_transactions', function (Blueprint $table) {
            $table->increments('id');
            $table->unsignedInteger('user_id');
            $table->string('type'); // 'credit' or 'debit'
            $table->decimal('amount', 18, 4);
            $table->decimal('balance_after', 18, 4);
            $table->string('reference')->nullable();
            $table->string('description')->nullable();
            $table->timestamps();

            $table->foreign('user_id')->references('id')->on('users')->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('wallet_transactions');

        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn([
                'wallet_balance',
                'credit_score',
                'is_verified',
                'credit_verified_at',
                'credit_verification_data',
            ]);
        });
    }
};
