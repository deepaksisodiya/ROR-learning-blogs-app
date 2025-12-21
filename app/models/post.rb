class Post < ApplicationRecord
  belongs_to :user, optional: true  # This is important!
  has_many :comments, dependent: :destroy  # Add this line

  validates :title, presence: true
  validates :content, presence: true
end
