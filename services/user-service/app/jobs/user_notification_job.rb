class UserNotificationJob
  include Sidekiq::Job
  
  def perform(user_id, event_type)
    user = User.find(user_id)
    
    # Publish message to RabbitMQ for notification service
    message = {
      event: event_type,
      user_id: user.id,
      email: user.email,
      full_name: user.full_name,
      timestamp: Time.current.iso8601
    }
    
    MessagePublisher.publish('user.events', message)
  end
end