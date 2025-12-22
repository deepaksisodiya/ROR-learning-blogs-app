class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy  # Add this line

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true

    # 🎯 ADD THIS CALLBACK
    after_create :send_welcome_email

    private

    def send_welcome_email
      # Queue background job instead of sending immediately
      SendWelcomeEmailJob.perform_later(self.id)
      Rails.logger.info "🚀 Welcome email job queued for #{self.name}"
    end
end
