require "test_helper"

class StudentTest < ActiveSupport::TestCase
  setup { @student = students(:one) }

  test "name is required" do
    @student.name = ""
    assert_not @student.valid?
    assert @student.errors[:name].any?
  end

  test "year_level must be between 1 and 5" do
    [0, 6].each do |bad|
      @student.year_level = bad
      assert_not @student.valid?, "#{bad} should be invalid"
    end
    [1, 5].each do |ok|
      @student.year_level = ok
      assert @student.valid?, "#{ok} should be valid"
    end
  end

  test "year_level is required" do
    @student.year_level = nil
    assert_not @student.valid?
  end

  test "tuition_fee, number_of_units and subject_count cannot be negative" do
    %i[tuition_fee number_of_units subject_count].each do |field|
      student = students(:one)
      student.send("#{field}=", -1)
      assert_not student.valid?, "#{field} -1 should be invalid"
    end
  end

  test "database blocks year_level outside 1..5 without validations" do
    @student.year_level = 9
    assert_raises(ActiveRecord::StatementInvalid) { @student.save(validate: false) }
  end

  test "database blocks negative tuition_fee without validations" do
    @student.tuition_fee = -1
    assert_raises(ActiveRecord::StatementInvalid) { @student.save(validate: false) }
  end

  test "database blocks NULL year_level without validations" do
    @student.year_level = nil
    assert_raises(ActiveRecord::StatementInvalid) { @student.save(validate: false) }
  end
end