require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "should load user fixture" do
    user = users(:deepak)
    assert_equal "deepak", user.name
    assert_equal "deepak@gmail.com", user.email
  end

  test "should not save user without name" do
    user = User.new(
      email: "test@example.com",
      password: "password123"
    )
    assert_not user.save, "Should not save user without name"
  end

  test "user should respond to posts" do
    user = users(:deepak)
    assert_respond_to user, :posts, "User should have posts association"
  end
end
