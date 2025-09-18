require 'active_support/all'
require 'jwt'
require 'bunny'

require_relative 'shared_models/json_web_token'
require_relative 'shared_models/message_publisher'
require_relative 'shared_models/payment_service'

module SharedModels
  # Shared utilities and models for microservices
end