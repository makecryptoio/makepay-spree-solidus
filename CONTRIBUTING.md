# Contributing

Before opening a pull request:

1. Run `node scripts/validate.mjs`.
2. Run Ruby syntax checks for changed files.
3. Run `gem build spree_makepay.gemspec`.
4. Test inside a Spree or Solidus host app for payment-method behavior changes.
5. Update docs when preferences, webhook behavior, or gateway methods change.
