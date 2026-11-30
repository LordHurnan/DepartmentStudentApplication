require "test_helper"

class TeacherTest < ActiveSupport::TestCase
  def build_teacher(attrs = {})
    Teacher.new({ name: "New Teacher", email: "new@example.com",
                  per_unit_rate: 100, department: departments(:one) }.merge(attrs))
  end

  test "valid with good data" do
    assert build_teacher.valid?
  end

  test "name is required" do
    assert_not build_teacher(name: "").valid?
  end

  test "email is required" do
    assert_not build_teacher(email: "").valid?
  end

  test "email must have a valid format" do
    assert_not build_teacher(email: "not-an-email").valid?
  end

  test "email must be unique, ignoring case" do
    assert_not build_teacher(email: teachers(:one).email.upcase).valid?
  end

  test "per_unit_rate cannot be negative" do
    assert_not build_teacher(per_unit_rate: -1).valid?
  end

  test "database blocks duplicate email without validations" do
    teacher = build_teacher(email: teachers(:one).email)
    assert_raises(ActiveRecord::RecordNotUnique) { teacher.save(validate: false) }
  end

  test "database blocks NULL email without validations" do
    assert_raises(ActiveRecord::StatementInvalid) { build_teacher(email: nil).save(validate: false) }
  end

  test "database blocks negative per_unit_rate without validations" do
    assert_raises(ActiveRecord::StatementInvalid) { build_teacher(per_unit_rate: -5).save(validate: false) }
  end
end