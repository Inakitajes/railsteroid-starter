class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Validations
  validates :username, presence: true, uniqueness: true
  
  # Callbacks
  before_create :generate_invitation_token
  
  private
  
  def generate_invitation_token
    self.invitation_token = SecureRandom.urlsafe_base64(16)
  end
end