class Api::V1::UsersController < ApplicationController
  skip_before_action :authenticate_request, only: [:create]
  before_action :set_user, only: [:show, :update, :destroy, :activate, :deactivate]
  
  def index
    users = User.active.page(params[:page])
    render json: users
  end
  
  def show
    render json: @user
  end
  
  def create
    user = User.new(user_params)
    
    if user.save
      # Publish user created event
      UserNotificationJob.perform_async(user.id, 'user_created')
      render json: user, status: :created
    else
      render json: { errors: user.errors }, status: :unprocessable_entity
    end
  end
  
  def update
    if @user.update(user_params)
      render json: @user
    else
      render json: { errors: @user.errors }, status: :unprocessable_entity
    end
  end
  
  def destroy
    @user.destroy
    head :no_content
  end
  
  def activate
    @user.update(status: :active)
    render json: @user
  end
  
  def deactivate
    @user.update(status: :inactive)
    render json: @user
  end
  
  private
  
  def set_user
    @user = User.find(params[:id])
  end
  
  def user_params
    params.require(:user).permit(:first_name, :last_name, :email, :password, :password_confirmation)
  end
end