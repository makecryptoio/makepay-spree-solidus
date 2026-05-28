require "rails/generators"

module SpreeMakePay
  module Generators
    class InstallGenerator < ::Rails::Generators::Base
      source_root File.expand_path("templates", __dir__)

      def add_routes
        route 'mount SpreeMakePay::Engine => "/spree_makepay"'
      end

      def copy_initializer
        template "spree_makepay.rb", "config/initializers/spree_makepay.rb"
      end
    end
  end
end
