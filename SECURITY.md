# Security Policy

## Supported Versions

Security fixes are prepared for the latest tagged release and the `main` branch.

## Reporting A Vulnerability

Report suspected vulnerabilities to `info@makepay.io` with enough detail to reproduce the issue. Please avoid public disclosure until the MakePay team has confirmed impact and prepared a fix.

## Store Integration Rules

- Keep MakePay API tokens in server-side encrypted credentials or payment-method preferences.
- Verify webhook signatures before changing payment/order state.
- Keep payment state transitions idempotent.
- Do not expose API tokens in storefront views, logs, or JavaScript.
