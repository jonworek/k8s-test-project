class Api::V1::OrdersController < ApplicationController
  before_action :set_order, only: [:show, :update, :cancel, :fulfill]
  
  def index
    orders = Order.for_user(current_user_id).recent
    render json: orders
  end
  
  def show
    render json: @order
  end
  
  def create
    order = Order.new(order_params.merge(user_id: current_user_id))
    
    if order.save
      # Process payment asynchronously
      OrderProcessingJob.perform_async(order.id)
      render json: order, status: :created
    else
      render json: { errors: order.errors }, status: :unprocessable_entity
    end
  end
  
  def update
    if @order.update(order_params)
      render json: @order
    else
      render json: { errors: @order.errors }, status: :unprocessable_entity
    end
  end
  
  def cancel
    if @order.can_cancel?
      @order.update(status: :cancelled)
      render json: @order
    else
      render json: { errors: 'Cannot cancel this order' }, status: :unprocessable_entity
    end
  end
  
  def fulfill
    if @order.can_fulfill?
      @order.update(status: :shipped)
      render json: @order
    else
      render json: { errors: 'Cannot fulfill this order' }, status: :unprocessable_entity
    end
  end
  
  private
  
  def set_order
    @order = Order.find(params[:id])
  end
  
  def order_params
    params.require(:order).permit(:total_amount, :items)
  end
  
  def current_user_id
    # Extract from JWT token
    @current_user_id ||= extract_user_id_from_token
  end
  
  def extract_user_id_from_token
    # Simplified - in real app, decode JWT properly
    request.headers['X-User-ID']&.to_i || 1
  end
end