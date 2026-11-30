require "test_helper"

class LaboratoryTest < ActiveSupport::TestCase
  test "name is required" do
    lab = Laboratory.new(name: "", department: departments(:one))
    assert_not lab.valid?
    assert lab.errors[:name].any?
  end
end