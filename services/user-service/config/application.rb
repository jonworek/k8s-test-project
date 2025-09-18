require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module UserService
  class Application < Rails::Application
    config.load_defaults 7.1

    # API-only application
    config.api_only = true

    # CORS configuration
    config.middleware.insert_before 0, Rack::Cors do
      allow do
        origins '*'
        resource '*', headers: :any, methods: [:get, :post, :put, :patch, :delete, :options, :head]
      end
    end

    # Configuration for microservice
    config.service_name = 'user-service'
    config.service_port = 3000
  end
end