<div class="row">
    <div class="col-md-8">
        {{ Form::checkbox('creditdirect_enabled', trans('setting::attributes.creditdirect_enabled'), trans('setting::settings.form.enable_creditdirect'), $errors, $settings) }}
        {{ Form::text('translatable[creditdirect_label]', trans('setting::attributes.translatable.creditdirect_label'), $errors, $settings, ['required' => true]) }}
        {{ Form::textarea('translatable[creditdirect_description]', trans('setting::attributes.translatable.creditdirect_description'), $errors, $settings, ['rows' => 3, 'required' => true]) }}
        {{ Form::checkbox('creditdirect_test_mode', trans('setting::attributes.creditdirect_test_mode'), trans('setting::settings.form.use_sandbox_for_test_payments'), $errors, $settings) }}

        <div class="{{ old('creditdirect_enabled', array_get($settings, 'creditdirect_enabled')) ? '' : 'hide' }}"
             id="creditdirect-fields">
            {{ Form::text('creditdirect_public_key', trans('setting::attributes.creditdirect_public_key'), $errors, $settings, ['required' => true]) }}
            {{ Form::text('creditdirect_private_key', trans('setting::attributes.creditdirect_private_key'), $errors, $settings, ['required' => true]) }}
            {{ Form::text('creditdirect_whatsapp_number', trans('setting::attributes.creditdirect_whatsapp_number'), $errors, $settings) }}
            <div class="form-group" style="margin-top: -10px; margin-bottom: 20px;">
                <div class="col-md-9 col-md-offset-3">
                    <span class="help-block text-muted">
                        Phone/WhatsApp number with country code (e.g. 2348012345678) where customer credit check details will be sent for manual funding and vetting.
                    </span>
                </div>
            </div>

            <div class="form-group">
                <label class="col-md-3 control-label text-left">{{ trans('setting::attributes.creditdirect_webhook_url') }}</label>
                <div class="col-md-9">
                    <div class="input-group">
                        <input type="text" class="form-control" id="creditdirect-webhook-url" value="{{ route('creditdirect.webhook') }}" readonly>
                        <span class="input-group-btn">
                            <button type="button" class="btn btn-default" onclick="copyCreditDirectWebhookUrl()" id="btn-copy-webhook">
                                <i class="fa fa-copy"></i> Copy
                            </button>
                        </span>
                    </div>
                    <span class="help-block text-muted" style="margin-top: 5px;">
                        Paste this Webhook URL into your Credit Direct Merchant Portal.
                    </span>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    function copyCreditDirectWebhookUrl() {
        var copyText = document.getElementById("creditdirect-webhook-url");
        copyText.select();
        copyText.setSelectionRange(0, 99999);
        navigator.clipboard.writeText(copyText.value).then(function() {
            var btn = document.getElementById("btn-copy-webhook");
            var originalText = btn.innerHTML;
            btn.innerHTML = '<i class="fa fa-check text-success"></i> Copied!';
            setTimeout(function() {
                btn.innerHTML = originalText;
            }, 2000);
        }).catch(function() {
            document.execCommand("copy");
            var btn = document.getElementById("btn-copy-webhook");
            var originalText = btn.innerHTML;
            btn.innerHTML = '<i class="fa fa-check text-success"></i> Copied!';
            setTimeout(function() {
                btn.innerHTML = originalText;
            }, 2000);
        });
    }
</script>

