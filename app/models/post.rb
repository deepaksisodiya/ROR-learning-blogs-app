class Post < ApplicationRecord
  belongs_to :user, optional: true  # This is important!
end
