class HealthController < ApplicationController
  skip_before_action :authenticate_request
  
  def check
    render json: {
      service: 'user-service',
      status: 'healthy',
      timestamp: Time.current,
      version: '1.0.0'
    }
  end
end