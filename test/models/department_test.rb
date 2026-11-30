require "test_helper"

class DepartmentTest < ActiveSupport::TestCase
  test "name is required" do
    assert_not Department.new(name: "").valid?
  end

  test "name must be unique, ignoring case" do
    assert_not Department.new(name: departments(:one).name.upcase).valid?
  end

  test "database blocks duplicate name without validations" do
    department = Department.new(name: departments(:one).name)
    assert_raises(ActiveRecord::RecordNotUnique) { department.save(validate: false) }
  end

  test "cannot be deleted while it still has students, teachers or labs" do
    department = departments(:one)
    assert_no_difference "Department.count" do
      assert_not department.destroy
    end
    assert department.errors.any?
  end
end