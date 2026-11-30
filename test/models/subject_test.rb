require "test_helper"

class SubjectTest < ActiveSupport::TestCase
  def build_subject(attrs = {})
    Subject.new({ name: "Math", number_of_units: 3, per_unit_rate: 100,
                  teacher: teachers(:one) }.merge(attrs))
  end

  test "valid with good data" do
    assert build_subject.valid?
  end

  test "name is required" do
    assert_not build_subject(name: "").valid?
  end

  test "number_of_units must be greater than 0" do
    assert_not build_subject(number_of_units: 0).valid?
  end

  test "per_unit_rate cannot be negative" do
    assert_not build_subject(per_unit_rate: -1).valid?
  end

  test "database blocks zero units without validations" do
    assert_raises(ActiveRecord::StatementInvalid) { build_subject(number_of_units: 0).save(validate: false) }
  end

  test "database blocks negative rate without validations" do
    assert_raises(ActiveRecord::StatementInvalid) { build_subject(per_unit_rate: -1).save(validate: false) }
  end
end