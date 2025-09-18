require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module OrderService
  class Application < Rails::Application
    config.load_defaults 7.1
    config.api_only = true

    config.middleware.insert_before 0, Rack::Cors do
      allow do
        origins '*'
        resource '*', headers: :any, methods: [:get, :post, :put, :patch, :delete, :options, :head]
      end
    end

    config.service_name = 'order-service'
    config.service_port = 3001
  end
end