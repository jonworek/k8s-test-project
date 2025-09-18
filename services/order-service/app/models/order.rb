class Order < ApplicationRecord
  validates :user_id, :total_amount, :status, presence: true
  validates :total_amount, numericality: { greater_than: 0 }
  
  enum status: { 
    pending: 0, 
    processing: 1, 
    paid: 2, 
    shipped: 3, 
    delivered: 4, 
    cancelled: 5 
  }
  
  scope :for_user, ->(user_id) { where(user_id: user_id) }
  scope :recent, -> { order(created_at: :desc) }
  
  def can_cancel?
    pending? || processing?
  end
  
  def can_fulfill?
    paid?
  end
end