require "securerandom"

module SpreeMakePay
  class Gateway
    def initialize(options = {})
      @options = options
    end

    def purchase(money, _source, options = {})
      checkout = CheckoutSession.new(@options).create(
        amount_minor: money.to_i,
        currency: options[:currency] || options.dig(:order, :currency) || "USD",
        external_id: options[:order_id] || options[:order_number] || options[:payment_id] || SecureRandom.uuid,
        description: "Spree/Solidus order #{options[:order_number] || options[:order_id] || 'checkout'}",
        metadata: metadata(options)
      )

      response(true, "MakePay checkout created", checkout, authorization: checkout["paymentId"] || checkout["sessionId"])
    rescue MakePay::Error => error
      response(false, error.message, {}, error_code: error.class.name)
    end

    def authorize(money, source, options = {})
      purchase(money, source, options)
    end

    def capture(_money, authorization, _options = {})
      response(true, "MakePay capture is webhook-driven", { authorization: authorization }, authorization: authorization)
    end

    def void(authorization, _source = nil, _options = {})
      response(false, "Void should be handled from MakePay or application workflow", { authorization: authorization })
    end

    def credit(_money, _source = nil, authorization = nil, _options = {})
      response(false, "Refunds should be handled from MakePay or application workflow", { authorization: authorization })
    end

    private

    def metadata(options)
      {
        "spree_order_id" => options[:order_id].to_s,
        "spree_order_number" => options[:order_number].to_s,
        "spree_payment_id" => options[:payment_id].to_s
      }
    end

    def response(success, message, params = {}, options = {})
      if defined?(ActiveMerchant::Billing::Response)
        ActiveMerchant::Billing::Response.new(success, message, params, options)
      else
        SimpleResponse.new(success, message, params, options)
      end
    end
  end

  class SimpleResponse
    attr_reader :message, :params, :authorization

    def initialize(success, message, params = {}, options = {})
      @success = success
      @message = message
      @params = params
      @authorization = options[:authorization]
    end

    def success?
      @success
    end
  end
end
