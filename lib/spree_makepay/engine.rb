module SpreeMakePay
  class Engine < ::Rails::Engine
    engine_name "spree_makepay"

    initializer "spree_makepay.filter_parameters" do |app|
      app.config.filter_parameters += [
        :makepay_token,
        :makepay_webhook_secret,
        :api_token,
        :webhook_secret
      ]
    end

    config.to_prepare do
      require "spree/payment_method/makepay"
      require "spree_makepay/gateway"
      require "spree_makepay/checkout_session"
      require "spree_makepay/webhook_verifier"
    end
  end
end
