module SpreeMakePay
  class CheckoutSession
    def initialize(options)
      @options = options
    end

    def create(amount_minor:, currency:, external_id:, description:, metadata: {})
      client.create_checkout_session(
        amount_minor: amount_minor,
        currency: currency,
        external_id: external_id,
        description: description,
        metadata: metadata
      )
    end

    private

    def client
      MakePay::Client.new(
        api_token: option(:api_token),
        api_base_url: option(:api_base_url, "https://api.makepay.io")
      )
    end

    def option(key, default = nil)
      @options[key] || @options[key.to_s] || default
    end
  end
end
