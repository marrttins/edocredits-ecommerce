<div class="row">
    <div class="col-md-8">
        {{ Form::checkbox('credably_enabled', trans('setting::attributes.credably_enabled'), trans('setting::settings.form.enable_credably'), $errors, $settings) }}
        <div class="form-group" style="margin-top: -10px; margin-bottom: 15px;">
            <div class="col-md-9 col-md-offset-3">
                <span class="help-block text-muted">
                    When enabled, Credably will be available at checkout and used for customer Credit Score Assessment on the user dashboard.
                </span>
            </div>
        </div>
        {{ Form::text('translatable[credably_label]', trans('setting::attributes.translatable.credably_label'), $errors, $settings, ['required' => true]) }}
        {{ Form::textarea('translatable[credably_description]', trans('setting::attributes.translatable.credably_description'), $errors, $settings, ['rows' => 3, 'required' => true]) }}
        {{ Form::checkbox('credably_test_mode', trans('setting::attributes.credably_test_mode'), trans('setting::settings.form.use_sandbox_for_test_payments'), $errors, $settings) }}
        <div class="form-group" style="margin-top: -10px; margin-bottom: 15px;">
            <div class="col-md-9 col-md-offset-3">
                <span class="help-block text-muted">
                    Both Test (<code>ck_test_...</code>) and Live (<code>ck_live_...</code>) keys use the same base URL: <code>https://api.credably.ng/v1</code>. Note: Credably customers &amp; installments require a Live key once your merchant account is approved.
                </span>
            </div>
        </div>

        <div id="credably-api-fields">
            {{ Form::text('credably_test_api_key', trans('setting::attributes.credably_test_api_key'), $errors, $settings) }}
            {{ Form::text('credably_live_api_key', trans('setting::attributes.credably_live_api_key'), $errors, $settings) }}
            {{ Form::text('credably_webhook_secret', trans('setting::attributes.credably_webhook_secret'), $errors, $settings) }}

            <div class="form-group">
                <label class="col-md-3 control-label text-left">{{ trans('setting::attributes.credably_webhook_url') }}</label>
                <div class="col-md-9">
                    <div class="input-group">
                        <input type="text" class="form-control" id="credably-webhook-url" value="{{ route('credably.webhook') }}" readonly>
                        <span class="input-group-btn">
                            <button type="button" class="btn btn-default" onclick="copyCredablyWebhookUrl()" id="btn-copy-credably-webhook">
                                <i class="fa fa-copy"></i> Copy
                            </button>
                        </span>
                    </div>
                    <span class="help-block text-muted" style="margin-top: 5px;">
                        Paste this Webhook URL into the Developer page of your Credably Merchant Dashboard.
                    </span>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    function copyCredablyWebhookUrl() {
        var copyText = document.getElementById("credably-webhook-url");
        copyText.select();
        copyText.setSelectionRange(0, 99999);
        navigator.clipboard.writeText(copyText.value).then(function() {
            var btn = document.getElementById("btn-copy-credably-webhook");
            var originalText = btn.innerHTML;
            btn.innerHTML = '<i class="fa fa-check text-success"></i> Copied!';
            setTimeout(function() {
                btn.innerHTML = originalText;
            }, 2000);
        }).catch(function() {
            document.execCommand("copy");
            var btn = document.getElementById("btn-copy-credably-webhook");
            var originalText = btn.innerHTML;
            btn.innerHTML = '<i class="fa fa-check text-success"></i> Copied!';
            setTimeout(function() {
                btn.innerHTML = originalText;
            }, 2000);
        });
    }
</script>
