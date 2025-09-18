class MessagePublisher
  def self.connection
    @connection ||= Bunny.new(ENV.fetch('RABBITMQ_URL', 'amqp://guest:guest@rabbitmq:5672'))
  end

  def self.channel
    @channel ||= begin
      connection.start
      connection.create_channel
    end
  end

  def self.publish(queue_name, message)
    queue = channel.queue(queue_name, durable: true)
    queue.publish(message.to_json, persistent: true)
  end

  def self.close
    connection.close if @connection
  end
end