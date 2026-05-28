module SpreeMakePay
  class WebhookVerifier
    def initialize(payment_method)
      @payment_method = payment_method
    end

    def verify!(payload, signature)
      MakePay::Webhook.verify!(
        payload,
        signature,
        @payment_method.preferred_webhook_secret
      )
    end
  end
end
