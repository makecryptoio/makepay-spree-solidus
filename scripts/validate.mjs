import { existsSync, readFileSync, readdirSync, statSync } from "node:fs";
import path from "node:path";

const root = process.cwd();
const requiredFiles = [
  "spree_makepay.gemspec",
  "Gemfile",
  "Rakefile",
  "lib/spree_makepay.rb",
  "lib/spree_makepay/version.rb",
  "lib/spree_makepay/engine.rb",
  "app/models/spree/payment_method/makepay.rb",
  "app/models/spree_makepay/gateway.rb",
  "app/services/spree_makepay/checkout_session.rb",
  "app/services/spree_makepay/webhook_verifier.rb",
  "app/controllers/spree_makepay/webhooks_controller.rb",
  "config/routes.rb",
  "lib/generators/spree_makepay/install/install_generator.rb",
  "lib/generators/spree_makepay/install/templates/spree_makepay.rb",
  "README.md",
  "CHANGELOG.md",
  "LICENSE",
  "SECURITY.md",
  "CONTRIBUTING.md",
  "docs/ROADMAP.md",
  "docs/REPOSITORY_PROTECTION.md",
  "docs/SPREE_SOLIDUS_CONTRACT.md"
];

const forbiddenPatterns = [
  new RegExp("Jo" + "zef\\s+Voj" + "tas", "i"),
  new RegExp("orange" + "btc", "i"),
  new RegExp("vc" + "p_[A-Za-z0-9]+"),
  new RegExp("sb" + "p_[A-Za-z0-9]+"),
  new RegExp("Payments" + "2025", "i")
];

function fail(message) {
  console.error(`validate: ${message}`);
  process.exitCode = 1;
}

for (const file of requiredFiles) {
  if (!existsSync(path.join(root, file))) {
    fail(`missing ${file}`);
  }
}

const gemspec = readFileSync(path.join(root, "spree_makepay.gemspec"), "utf8");
for (const expected of ['spec.name = "spree_makepay"', 'spec.add_dependency "makepay"', 'spec.add_dependency "rails"', "rubygems_mfa_required"]) {
  if (!gemspec.includes(expected)) {
    fail(`gemspec missing ${expected}`);
  }
}

const paymentMethod = readFileSync(path.join(root, "app/models/spree/payment_method/makepay.rb"), "utf8");
for (const expected of ["PaymentMethod::MakePay", "payment_source_class", "gateway_class", "preferred_api_token"]) {
  if (!paymentMethod.includes(expected)) {
    fail(`payment method missing ${expected}`);
  }
}

const webhook = readFileSync(path.join(root, "app/controllers/spree_makepay/webhooks_controller.rb"), "utf8");
for (const expected of ["WebhookVerifier", "X-MakePay-Signature", "payment_method_id"]) {
  if (!webhook.includes(expected)) {
    fail(`webhook controller missing ${expected}`);
  }
}

function listFiles(directory) {
  const files = [];
  for (const entry of readdirSync(directory)) {
    if ([".git", "pkg", "vendor", "node_modules"].includes(entry)) {
      continue;
    }
    const absolute = path.join(directory, entry);
    const relative = path.relative(root, absolute);
    const stat = statSync(absolute);
    if (stat.isDirectory()) {
      files.push(...listFiles(absolute));
    } else {
      files.push(relative);
    }
  }
  return files;
}

for (const file of listFiles(root)) {
  const body = readFileSync(path.join(root, file), "utf8");
  for (const pattern of forbiddenPatterns) {
    if (pattern.test(body)) {
      fail(`${file} contains forbidden pattern ${pattern}`);
    }
  }
}

if (process.exitCode) {
  process.exit();
}

console.log("validate: Spree/Solidus gem metadata and safety checks passed");
