class OrderProcessingJob
  include Sidekiq::Job
  
  def perform(order_id)
    order = Order.find(order_id)
    
    # Call payment service
    payment_response = PaymentService.process_payment(
      order_id: order.id,
      amount: order.total_amount,
      user_id: order.user_id
    )
    
    if payment_response[:success]
      order.update(status: :paid)
      
      # Publish order paid event
      message = {
        event: 'order_paid',
        order_id: order.id,
        user_id: order.user_id,
        amount: order.total_amount,
        timestamp: Time.current.iso8601
      }
      
      MessagePublisher.publish('order.events', message)
    else
      order.update(status: :cancelled)
    end
  end
end