<div class="row">
    <div class="col-md-8">
        {{ Form::checkbox('wallet_enabled', trans('setting::attributes.wallet_enabled'), trans('setting::settings.form.enable_wallet'), $errors, $settings) }}
        {{ Form::text('translatable[wallet_label]', trans('setting::attributes.translatable.wallet_label'), $errors, $settings, ['required' => true]) }}
        {{ Form::textarea('translatable[wallet_description]', trans('setting::attributes.translatable.wallet_description'), $errors, $settings, ['rows' => 3, 'required' => true]) }}
    </div>
</div>
