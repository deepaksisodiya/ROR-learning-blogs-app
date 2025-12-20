require "test_helper"

class SimpleTest < ActiveSupport::TestCase
  test "simple assertion" do
    assert true, "This should always pass"
  end

  test "simple math" do
    assert_equal 4, 2 + 2, "Two plus two should equal four"
  end
end