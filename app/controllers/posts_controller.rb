class PostsController < ApplicationController
  def index
    @posts = Post.where(published: true)
  end

  def show
    @post = Post.find(params[:id])
  end

  def new
    @post = Post.new
  end

   def create
    @post = Post.new(post_params)

    # Only assign user if users exist
    @post.user = User.first if User.any?

    if @post.save
      redirect_to @post, notice: "Post was successfully created!"
    else
      # This will show what errors occurred
      flash.now[:alert] = "Post could not be created: #{@post.errors.full_messages.join(', ')}"
      render :new
    end
  end

  def edit
    @post = Post.find(params[:id])
  end

  def update
    @post = Post.find(params[:id])

    if @post.update(post_params)
      redirect_to @post, notice: "Post was successfully updated!"
    else
      render :edit
    end
  end

  def destroy
    @post = Post.find(params[:id])
    @post.destroy
    redirect_to posts_path, notice: "Post was successfully deleted!"
  end

  private

  def post_params
    params.require(:post).permit(:title, :content, :published)
  end
end
