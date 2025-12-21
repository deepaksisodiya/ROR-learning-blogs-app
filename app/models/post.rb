class Post < ApplicationRecord
  belongs_to :user, optional: true  # This is important!
  has_many :comments, dependent: :destroy  # Add this line

  validates :title, presence: true
  validates :content, presence: true

    # 🎯 ADD THESE SCOPES
    scope :published, -> { where(published: true) }
    scope :drafts, -> { where(published: false) }
    scope :recent, -> { order(created_at: :desc) }
    scope :oldest, -> { order(created_at: :asc) }
    scope :by_author, ->(user) { where(user: user) }
    scope :with_comments, -> { joins(:comments).distinct }
    scope :popular, -> { joins(:comments).group("posts.id").order("COUNT(comments.id) DESC") }

    # 🎯 ADD THESE CALLBACKS
    before_save :generate_slug, if: :title_changed?

    # 🎯 ADD THESE CUSTOM METHODS
    def reading_time
      words_per_minute = 200
      word_count = content.split.size
      (word_count.to_f / words_per_minute).ceil
    end

    def excerpt(limit = 150)
      content.truncate(limit)
    end

    def to_param
      slug.present? ? slug : id.to_s
    end

    private

    def generate_slug
      base_slug = title.parameterize
      self.slug = ensure_unique_slug(base_slug)
    end

    def ensure_unique_slug(base_slug)
      slug_candidate = base_slug
      counter = 1

      while Post.where(slug: slug_candidate).where.not(id: id).exists?
        slug_candidate = "#{base_slug}-#{counter}"
        counter += 1
      end

      slug_candidate
    end
end
