class Api::V1::AuthController < ApplicationController
  skip_before_action :authenticate_request, only: [:login]
  
  def login
    user = User.find_by(email: params[:email])
    
    if user&.authenticate(params[:password])
      token = JsonWebToken.encode(user.to_jwt_payload)
      render json: { token: token, user: user }
    else
      render json: { errors: 'Invalid credentials' }, status: :unauthorized
    end
  end
  
  def logout
    # In a stateless JWT system, logout is handled client-side
    head :no_content
  end
  
  def me
    render json: current_user
  end
end