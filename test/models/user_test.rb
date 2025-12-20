require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "should create user with valid attributes" do
    user = User.new(
      name: "deepak",
      email: "email@gmail.com",
      password: "password123"
    )
    assert user.save, "Should save user with valid attributes"
    assert_equal "deepak", user.name
    assert_equal "email@gmail.com", user.email
  end

  test "should not save user without name" do
    user = User.new(
      email: "test@example.com",
      password: "password123"
    )
    assert_not user.save, "Should not save user without name"
  end

  test "user should respond to posts" do
    user = User.new(
      name: "Test User",
      email: "test@example.com",
      password: "password123"
    )
    assert_respond_to user, :posts, "User should have posts association"
  end
end
