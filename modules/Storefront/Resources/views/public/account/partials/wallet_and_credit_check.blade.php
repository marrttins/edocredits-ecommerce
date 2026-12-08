<div class="wallet-credit-cards" style="margin-bottom: 24px;">
    <div class="row" style="display: flex; flex-wrap: wrap; margin-left: -10px; margin-right: -10px;">
        {{-- Wallet Balance Card --}}
        <div class="col-md-6" style="padding-left: 10px; padding-right: 10px; margin-bottom: 15px;">
            <div class="card-wallet" style="background: linear-gradient(135deg, #1e3a8a 0%, #3b82f6 100%); color: #ffffff; border-radius: 12px; padding: 22px 20px; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.15); height: 100%; display: flex; flex-direction: column; justify-content: space-between;">
                <div>
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px;">
                        <span style="font-size: 13px; font-weight: 600; letter-spacing: 0.5px; text-transform: uppercase; color: #bfdbfe;">
                            <i class="las la-wallet" style="font-size: 16px;"></i> My Wallet
                        </span>
                        <span style="background: rgba(255, 255, 255, 0.2); padding: 3px 10px; border-radius: 20px; font-size: 11px; font-weight: 600;">
                            Active
                        </span>
                    </div>
                    <div style="font-size: 28px; font-weight: 800; margin-bottom: 6px; letter-spacing: -0.5px;" id="dashboard-wallet-balance">
                        {{ $account->wallet_balance_money->format() }}
                    </div>
                    <div style="font-size: 12px; color: #dbeafe; line-height: 1.4;">
                        Available balance for instant checkout purchases. Admin funds your wallet after credit verification.
                    </div>
                </div>

                @php
                    $adminWhatsApp = preg_replace('/[^0-9]/', '', setting('creditdirect_whatsapp_number') ?: '');
                    $waFundingMsg = rawurlencode("Hello Admin, I would like to request wallet funding for my account on " . (setting('store_name') ?: 'EdoCredits') . " (User ID: #{$account->id}, Name: {$account->full_name}, Email: {$account->email}, Current Balance: " . $account->wallet_balance_money->format() . ").");
                @endphp
                @if ($adminWhatsApp)
                    <div style="margin-top: 15px; padding-top: 12px; border-top: 1px solid rgba(255, 255, 255, 0.15);">
                        <a href="https://wa.me/{{ $adminWhatsApp }}?text={{ $waFundingMsg }}" target="_blank" style="display: inline-flex; align-items: center; gap: 6px; color: #ffffff; background: #25d366; text-decoration: none; padding: 6px 14px; border-radius: 6px; font-size: 12px; font-weight: 600; box-shadow: 0 2px 6px rgba(0,0,0,0.1);">
                            <i class="lab la-whatsapp" style="font-size: 15px;"></i> Request Funding via WhatsApp
                        </a>
                    </div>
                @endif
            </div>
        </div>

        {{-- Credit Check & Score Card --}}
        @php
            $activeCreditProvider = \Modules\Account\Http\Controllers\CreditCheckController::activeProvider();
            $creditProviderName = $activeCreditProvider === 'credably' ? 'Credably' : 'Credit Direct';
        @endphp
        <div class="col-md-6" style="padding-left: 10px; padding-right: 10px; margin-bottom: 15px;">
            <div class="card-credit" style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 22px 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.04); height: 100%; display: flex; flex-direction: column; justify-content: space-between;">
                <div>
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px;">
                        <span style="font-size: 13px; font-weight: 600; letter-spacing: 0.5px; text-transform: uppercase; color: #64748b;">
                            <i class="las la-shield-alt" style="font-size: 16px;"></i> {{ $creditProviderName }} Assessment
                        </span>
                        <div id="credit-status-badge">
                            @if ($account->is_verified)
                                <span class="badge" style="background: #10b981; color: #ffffff; padding: 4px 10px; border-radius: 20px; font-size: 12px; font-weight: 600;">
                                    <i class="las la-check-circle"></i> Verified
                                </span>
                            @else
                                <span class="badge" style="background: #f59e0b; color: #ffffff; padding: 4px 10px; border-radius: 20px; font-size: 12px; font-weight: 600;">
                                    <i class="las la-exclamation-circle"></i> Unverified
                                </span>
                            @endif
                        </div>
                    </div>

                    <div id="credit-score-section">
                        @if ($account->is_verified)
                            <div style="display: flex; align-items: baseline; gap: 8px; margin-bottom: 6px;">
                                <span style="font-size: 28px; font-weight: 800; color: #10b981;" id="dashboard-credit-score">
                                    {{ $account->credit_score }}
                                </span>
                                <span style="font-size: 14px; font-weight: 600; color: #94a3b8;">/ 850</span>
                                <span style="color: #10b981; font-size: 20px; margin-left: 4px;" title="Credit Direct Verified">
                                    <i class="las la-check-circle"></i>
                                </span>
                            </div>
                            <div style="font-size: 12px; color: #64748b; line-height: 1.4;">
                                Verified with {{ $creditProviderName }}. Your details have been submitted for manual funding &amp; vetting.
                            </div>
                        @else
                            <div style="font-size: 15px; font-weight: 700; color: #1e293b; margin-bottom: 6px;">
                                Validate Your Credit Score
                            </div>
                            <div style="font-size: 12px; color: #64748b; line-height: 1.4; margin-bottom: 12px;">
                                Complete a quick {{ $creditProviderName }} check to verify your account, unlock credit limits, and qualify for wallet funding.
                            </div>
                            <div class="form-group" style="margin-bottom: 0;">
                                <label for="credit-check-amount" style="display: block; font-size: 11px; font-weight: 600; text-transform: uppercase; letter-spacing: 0.4px; color: #475569; margin-bottom: 5px;">
                                    Validation Amount (NGN)
                                </label>
                                <div style="display: flex; align-items: center; border: 1px solid #cbd5e1; border-radius: 6px; overflow: hidden; background: #f1f5f9;">
                                    <span style="padding: 7px 12px; font-size: 13px; font-weight: 700; color: #334155; background: #e2e8f0; border-right: 1px solid #cbd5e1;">₦</span>
                                    <input
                                        type="text"
                                        id="credit-check-amount"
                                        name="credit_check_amount"
                                        value="1,000"
                                        data-amount="1000"
                                        readonly
                                        tabindex="-1"
                                        style="border: none; background: transparent; padding: 7px 12px; font-size: 14px; font-weight: 700; color: #0f172a; width: 100%; cursor: not-allowed; outline: none; pointer-events: none;"
                                    >
                                    <span style="padding: 0 10px; font-size: 11px; font-weight: 600; color: #64748b; white-space: nowrap;">Fixed</span>
                                </div>
                            </div>
                        @endif
                    </div>
                </div>

                <div style="margin-top: 15px; padding-top: 12px; border-top: 1px solid #f1f5f9;" id="credit-action-section">
                    @if ($account->is_verified)
                        @php
                            $waVettingMsg = rawurlencode("Hello Admin, my credit check on " . (setting('store_name') ?: 'EdoCredits') . " has been verified (User #{$account->id}, {$account->full_name}, Phone: {$account->phone}, Credit Score: {$account->credit_score}/850). Please proceed with manual vetting.");
                        @endphp
                        @if ($adminWhatsApp)
                            <a href="https://wa.me/{{ $adminWhatsApp }}?text={{ $waVettingMsg }}" target="_blank" style="display: inline-flex; align-items: center; gap: 6px; color: #065f46; background: #d1fae5; text-decoration: none; padding: 6px 14px; border-radius: 6px; font-size: 12px; font-weight: 600; border: 1px solid #a7f3d0;">
                                <i class="lab la-whatsapp" style="font-size: 15px; color: #10b981;"></i> WhatsApp Vetting
                            </a>
                        @endif
                    @else
                        <button type="button" class="btn btn-primary" id="btn-trigger-credit-check" onclick="startCreditCheckFlow()" style="display: inline-flex; align-items: center; gap: 8px; font-size: 13px; font-weight: 600; padding: 8px 18px; border-radius: 6px; cursor: pointer;">
                            <i class="las la-shield-alt" style="font-size: 16px;"></i> Check Credit Score
                        </button>
                    @endif
                </div>
            </div>
        </div>
    </div>
</div>

{{-- Credit Direct Script & Verification Handler --}}
@push('scripts')
    <script src="https://checkout.creditdirect.ng/bnpl/checkout.min.js"></script>
    <script
        src="https://cdnjs.cloudflare.com/ajax/libs/crypto-js/4.1.1/crypto-js.min.js"
        integrity="sha512-E8QSvWZ0eCLGk4km3hxSsNmGWbLtSCSUcewDQPQWZF6pEU8GlT8a5fF32wOl1i8ftdMhssTrF/OhyGWwonTcXA=="
        crossorigin="anonymous"
        referrerpolicy="no-referrer"
    ></script>

    <script>
        function generateUniqueSessionId(length) {
            var characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
            var result = '';
            for (var i = 0; i < length; i++) {
                result += characters.charAt(Math.floor(Math.random() * characters.length));
            }
            return result;
        }

        function signTransaction(transaction, privateKey) {
            var key = CryptoJS.enc.Utf8.parse(privateKey);
            var sm = transaction.sessionId + transaction.customerEmail + transaction.totalAmount;
            var messageData = CryptoJS.enc.Utf8.parse(sm);
            return CryptoJS.enc.Hex.stringify(CryptoJS.HmacSHA256(messageData, key));
        }

        function startCreditCheckFlow() {
            var btn = document.getElementById("btn-trigger-credit-check");
            if (btn) {
                btn.disabled = true;
                btn.innerHTML = '<i class="las la-spinner la-spin" style="font-size: 16px;"></i> Initiating {{ $creditProviderName }}...';
            }

            var csrfToken = '{{ csrf_token() }}';

            fetch('{{ route("account.credit_check.initiate") }}', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'Accept': 'application/json',
                    'X-CSRF-TOKEN': csrfToken,
                    'X-Requested-With': 'XMLHttpRequest'
                },
                body: JSON.stringify({ _token: csrfToken, amount: 1000 })
            })
            .then(function(res) {
                return res.json().then(function(data) {
                    return { ok: res.ok, status: res.status, data: data };
                });
            })
            .then(function(result) {
                if (!result.ok) {
                    throw new Error((result.data && result.data.message) ? result.data.message : 'Server returned status ' + result.status);
                }

                var data = result.data;

                // Handle Credably server-side credit check response
                if (data.provider === 'credably') {
                    if (data.status === 'invite_required' && data.inviteUrl) {
                        alert(data.message || 'Please complete your Credably profile in the new tab, then return and click Check Credit Score again.');
                        window.open(data.inviteUrl, '_blank');
                        if (btn) {
                            btn.disabled = false;
                            btn.innerHTML = '<i class="las la-shield-alt"></i> Check Credit Score';
                        }
                        return;
                    }

                    if (data.status === 'verified') {
                        alert(data.message || 'Credably credit check verified successfully!');
                        if (data.whatsapp_url) {
                            window.open(data.whatsapp_url, '_blank');
                        }
                        window.location.reload();
                        return;
                    }

                    throw new Error(data.message || 'Unexpected response from Credably.');
                }

                // Handle Credit Direct popup widget flow
                if (typeof Connect === 'undefined') {
                    throw new Error("Credit Direct library is not loaded. Please ensure you have an active internet connection and that no ad-blocker is blocking checkout.creditdirect.ng.");
                }

                var transaction = {
                    totalAmount: data.totalAmount,
                    customerEmail: data.customerEmail,
                    customerPhone: data.customerPhone,
                    sessionId: generateUniqueSessionId(15),
                    metaData: JSON.stringify({ type: 'credit_check_verification' }),
                    products: data.products
                };

                var freshSignature = signTransaction(transaction, data.privateKey);
                var checkoutTransactionId = null;

                var config = {
                    publicKey: data.publicKey,
                    signature: freshSignature,
                    transaction: transaction,
                    isLive: data.isLive,
                    onSuccess: function(response) {
                        console.log("Credit Direct assessment success:", response);
                        if (btn) {
                            btn.innerHTML = '<i class="las la-spinner la-spin"></i> Verifying Assessment...';
                        }

                        // Submit verification to backend
                        fetch('{{ route("account.credit_check.verify") }}', {
                            method: 'POST',
                            headers: {
                                'Content-Type': 'application/json',
                                'Accept': 'application/json',
                                'X-CSRF-TOKEN': csrfToken,
                                'X-Requested-With': 'XMLHttpRequest'
                            },
                            body: JSON.stringify({
                                _token: csrfToken,
                                checkoutTransactionId: (response && response.checkoutTransactionId) || checkoutTransactionId || transaction.sessionId,
                                response: response
                            })
                        })
                        .then(function(vRes) {
                            return vRes.json();
                        })
                        .then(function(verifyRes) {
                            alert(verifyRes.message || 'Credit check verified successfully!');

                            // If admin WhatsApp is configured, open WhatsApp in new tab for manual funding/vetting
                            if (verifyRes.whatsapp_url) {
                                window.open(verifyRes.whatsapp_url, '_blank');
                            }

                            // Reload page to show verified checkmark and score
                            window.location.reload();
                        })
                        .catch(function(err) {
                            console.error("Verification error:", err);
                            alert(err.message || 'Error recording verification.');
                            if (btn) {
                                btn.disabled = false;
                                btn.innerHTML = '<i class="las la-shield-alt"></i> Check Credit Score';
                            }
                        });
                    },
                    onClose: function() {
                        console.log("Credit Direct widget closed.");
                        if (btn) {
                            btn.disabled = false;
                            btn.innerHTML = '<i class="las la-shield-alt"></i> Check Credit Score';
                        }
                    },
                    onPopup: function(response) {
                        console.log("Credit Direct onPopup:", response);
                        if (response && response.checkoutTransactionId) {
                            checkoutTransactionId = response.checkoutTransactionId;
                        }
                    },
                    onError: function(err) {
                        console.error("Credit Direct onError:", err);
                        alert("An error occurred during Credit Direct assessment. Please try again.");
                        if (btn) {
                            btn.disabled = false;
                            btn.innerHTML = '<i class="las la-shield-alt"></i> Check Credit Score';
                        }
                    }
                };

                var connect = new Connect(config);
                connect.setup();
                connect.open();
            })
            .catch(function(err) {
                console.error("Initiate credit check error:", err);
                alert(err.message || 'Failed to initiate credit check. Please try again later.');
                if (btn) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="las la-shield-alt"></i> Check Credit Score';
                }
            });
        }
    </script>
@endpush
