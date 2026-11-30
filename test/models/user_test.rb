require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "database blocks an invalid role" do
    user = users(:one)
    assert_raises(ActiveRecord::StatementInvalid) do
      User.connection.execute("UPDATE users SET role = 'hacker' WHERE id = #{user.id}")
    end
  end
end