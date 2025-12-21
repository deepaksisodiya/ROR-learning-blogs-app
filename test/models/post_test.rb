require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "should load published post fixture" do
    post = posts(:published_post)
    assert_equal "title of post", post.title
    assert_equal "content of the post", post.content
    assert post.published?
    assert_equal users(:deepak), post.user
  end

  test "should load draft post fixture" do
    post = posts(:draft_post)
    assert_equal "Work in Progress", post.title
    assert_not post.published?
    assert_equal users(:jane), post.user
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
