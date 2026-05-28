module Spree
  class PaymentMethod::MakePay < PaymentMethod
    preference :api_base_url, :string, default: "https://api.makepay.io"
    preference :api_token, :password
    preference :webhook_secret, :password

    def payment_source_class
      nil
    end

    def source_required?
      false
    end

    def payment_profiles_supported?
      false
    end

    def method_type
      "makepay"
    end

    def partial_name
      "makepay"
    end

    def gateway_class
      SpreeMakePay::Gateway
    end

    def makepay_client
      MakePay::Client.new(
        api_token: preferred_api_token,
        api_base_url: preferred_api_base_url
      )
    end
  end
end
