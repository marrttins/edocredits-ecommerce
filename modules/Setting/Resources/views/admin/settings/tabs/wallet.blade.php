<div class="row">
    <div class="col-md-8">
        {{ Form::checkbox('wallet_enabled', trans('setting::attributes.wallet_enabled'), trans('setting::settings.form.enable_wallet'), $errors, $settings) }}
        {{ Form::text('translatable[wallet_label]', trans('setting::attributes.translatable.wallet_label'), $errors, $settings, ['required' => true]) }}
        {{ Form::textarea('translatable[wallet_description]', trans('setting::attributes.translatable.wallet_description'), $errors, $settings, ['rows' => 3, 'required' => true]) }}
        {{ Form::text('creditdirect_whatsapp_number', trans('setting::attributes.creditdirect_whatsapp_number'), $errors, $settings) }}
        <div class="form-group" style="margin-top: -10px; margin-bottom: 20px;">
            <div class="col-md-9 col-md-offset-3">
                <span class="help-block text-muted">
                    Phone/WhatsApp number with country code (e.g. 2348012345678) where customer credit check &amp; wallet funding requests will be sent for manual vetting and funding.
                </span>
            </div>
        </div>
    </div>
</div>
