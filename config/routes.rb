SpreeMakePay::Engine.routes.draw do
  post "webhooks/:payment_method_id", to: "webhooks#create", as: :webhook
end
