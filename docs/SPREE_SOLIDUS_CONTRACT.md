# Spree/Solidus Contract

## Payment Method

`Spree::PaymentMethod::MakePay` defines:

- `api_base_url`
- `api_token`
- `webhook_secret`

It does not require a reusable payment source.

## Gateway

`SpreeMakePay::Gateway` implements:

- `purchase`
- `authorize`
- `capture`
- `void`
- `credit`

Purchase creates a MakePay checkout session and returns an ActiveMerchant response when ActiveMerchant is available.

## Webhooks

The mounted route verifies `X-MakePay-Signature` before parsing the event. Host apps should connect verified events to payment/order state transitions.
