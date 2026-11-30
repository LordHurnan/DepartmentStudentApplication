require "test_helper"

class ClasslistTest < ActiveSupport::TestCase
  test "student cannot be enrolled twice in the same section" do
    existing = classlists(:one)
    duplicate = Classlist.new(student: existing.student, section: existing.section)

    assert_not duplicate.valid?
    assert_includes duplicate.errors[:student_id], "is already enrolled in this section"
  end

  test "enrollment fails with a message when the student is invalid" do
    student = students(:one)
    student.update_columns(name: "")
    classlist = Classlist.new(student: student, section: sections(:two))

    assert_no_difference "Classlist.count" do
      assert_not classlist.save
    end
    assert_match(/Student could not be updated/, classlist.errors.full_messages.to_sentence)
  end

  test "database blocks a duplicate enrollment without validations" do
    existing = classlists(:one)
    duplicate = Classlist.new(student: existing.student, section: existing.section)
    assert_raises(ActiveRecord::RecordNotUnique) { duplicate.save(validate: false) }
  end
end