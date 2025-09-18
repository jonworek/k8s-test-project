require 'httparty'

class PaymentService
  include HTTParty
  base_uri ENV.fetch('PAYMENT_SERVICE_URL', 'http://payment-service:3002')

  def self.process_payment(order_id:, amount:, user_id:)
    response = post('/api/v1/payments', {
      body: {
        payment: {
          order_id: order_id,
          amount: amount,
          user_id: user_id
        }
      }.to_json,
      headers: { 'Content-Type' => 'application/json' }
    })

    if response.success?
      { success: true, payment_id: response.parsed_response['id'] }
    else
      { success: false, error: response.parsed_response['errors'] }
    end
  rescue => e
    { success: false, error: e.message }
  end
end