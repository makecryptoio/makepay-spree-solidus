require_relative "lib/spree_makepay/version"

Gem::Specification.new do |spec|
  spec.name = "spree_makepay"
  spec.version = SpreeMakePay::VERSION
  spec.authors = ["MakePay"]
  spec.email = ["info@makepay.io"]

  spec.summary = "MakePay payment integration for Spree and Solidus."
  spec.description = "Rails engine for Spree/Solidus stores that need MakePay checkout sessions, payment method configuration, and webhook verification."
  spec.homepage = "https://github.com/makecryptoio/makepay-spree-solidus"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata["rubygems_mfa_required"] = "true"

  spec.files = Dir[
    "app/**/*",
    "config/**/*",
    "lib/**/*.rb",
    "README.md",
    "LICENSE",
    "CHANGELOG.md"
  ]
  spec.require_paths = ["lib"]

  spec.add_dependency "makepay", "~> 0.1"
  spec.add_dependency "rails", ">= 7.1", "< 9.0"

  spec.add_development_dependency "rake", "~> 13.2"
end
