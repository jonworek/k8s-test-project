class User < ApplicationRecord
  has_secure_password
  
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :first_name, :last_name, presence: true
  
  enum status: { active: 0, inactive: 1, suspended: 2 }
  
  scope :active, -> { where(status: :active) }
  
  def full_name
    "#{first_name} #{last_name}"
  end
  
  def to_jwt_payload
    {
      user_id: id,
      email: email,
      full_name: full_name,
      status: status
    }
  end
end