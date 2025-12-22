class Api::V1::PostsController < Api::V1::BaseController
    before_action :set_post, only: [ :show ]

    # GET /api/v1/posts
    def index
      @posts = Post.published.recent.includes(:user, :comments)

      render json: {
        posts: @posts.map { |post| post_json(post) },
        total_count: @posts.count,
        page: 1,
        per_page: @posts.count
      }
    end

    # GET /api/v1/posts/:id
    def show
      render json: {
        post: detailed_post_json(@post)
      }
    end

    # POST /api/v1/posts
    def create
      @post = Post.new(post_params)
      @post.user = current_api_user if current_api_user

      if @post.save
        render json: {
          post: detailed_post_json(@post),
          message: "Post created successfully"
        }, status: :created
      else
        render json: {
          error: "Failed to create post",
          details: @post.errors.full_messages
        }, status: :unprocessable_entity
      end
    end

    private

    def set_post
      @post = Post.find(params[:id])
    end

    def post_params
      params.require(:post).permit(:title, :content, :published)
    end

    def post_json(post)
      {
        id: post.id,
        title: post.title,
        slug: post.slug,
        excerpt: post.excerpt,
        published: post.published,
        reading_time: post.reading_time,
        author: post.user&.name,
        comments_count: post.comments.count,
        created_at: post.created_at,
        updated_at: post.updated_at
      }
    end

    def detailed_post_json(post)
      post_json(post).merge(
        content: post.content,
        comments: post.comments.includes(:user).map { |comment|
          {
            id: comment.id,
            content: comment.content,
            author: comment.user.name,
            created_at: comment.created_at
          }
        }
      )
    end

    def current_api_user
      # For now, return first user - we'll improve this
      User.first
    end
end
