require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "should create post with valid attributes" do
    post = Post.new({
      title: "title",
      content: "content",
      published: true
    })
    assert post.save, "Should save post with valid attributes"
    assert_equal "title", post.title
    assert_equal "content", post.content
  end

  test "should require title" do
    post = Post.new({
      content: "content",
      published: true
    })
    assert_not post.save, "Should not save post without title attribute"
  end

  test "should require content" do
    post = Post.new({
      title: "title",
      published: true
    })
    assert_not post.save, "Should not save post without content attribute"
  end

  test "should belong to user" do
    post = Post.new
    assert_respond_to post, :user, "Post should belong to user"
  end
end
