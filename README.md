# MakePay Spree/Solidus

Payment integration gem for Spree and Solidus stores using MakePay checkout.

This package builds on the base `makepay` Ruby gem and provides:

- `Spree::PaymentMethod::MakePay`;
- a gateway adapter with `purchase`, `authorize`, `capture`, `void`, and `credit` methods;
- checkout-session creation helper;
- webhook signature verification;
- a mountable webhook route.

## Install

```ruby
gem "makepay"
gem "spree_makepay"
```

Run:

```bash
bin/rails generate spree_makepay:install
```

Create a new payment method in the Spree/Solidus admin with type:

```text
Spree::PaymentMethod::MakePay
```

Configure:

- `api_base_url`
- `api_token`
- `webhook_secret`

## Webhook URL

If mounted at `/spree_makepay`, configure MakePay to send webhooks to:

```text
https://your-store.example.com/spree_makepay/webhooks/:payment_method_id
```

Spree 5 installations that prefer the built-in payment webhook endpoint can also adapt the verifier service behind their `POST /api/v3/webhooks/payments/:payment_method_id` flow.

## Payment Flow

```mermaid
sequenceDiagram
    participant Customer
    participant Store as Spree/Solidus
    participant MakePay

    Customer->>Store: Select MakePay
    Store->>MakePay: Create checkout session
    MakePay-->>Store: checkoutUrl
    Store-->>Customer: Redirect or expose checkout URL
    MakePay-->>Store: Signed webhook
    Store->>Store: Mark payment/order paid
```

## Development

```bash
node scripts/validate.mjs
ruby -c lib/spree_makepay.rb
gem build spree_makepay.gemspec
```

Full integration tests should run inside a host Spree or Solidus application once the base `makepay` gem is published.
