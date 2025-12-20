class Post < ApplicationRecord
  belongs_to :user, optional: true  # This is important!

  validates :title, presence: true
  validates :content, presence: true
end
