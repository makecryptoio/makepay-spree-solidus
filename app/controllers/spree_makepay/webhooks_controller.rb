module SpreeMakePay
  class WebhooksController < ActionController::API
    def create
      payment_method = Spree::PaymentMethod.find(params.fetch(:payment_method_id))
      payload = request.raw_post
      signature = request.headers["X-MakePay-Signature"]

      WebhookVerifier.new(payment_method).verify!(payload, signature)
      event = JSON.parse(payload)

      handle_event(payment_method, event)
      head :ok
    rescue ActiveRecord::RecordNotFound
      render json: { error: "payment_method_not_found" }, status: :not_found
    rescue JSON::ParserError
      render json: { error: "invalid_json" }, status: :bad_request
    rescue MakePay::WebhookVerificationError
      render json: { error: "invalid_signature" }, status: :unauthorized
    end

    private

    def handle_event(_payment_method, event)
      Rails.logger.info("MakePay Spree/Solidus webhook received: #{event.fetch('id', 'unknown')}")
    end
  end
end
