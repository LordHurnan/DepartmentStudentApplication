require "test_helper"

class SectionTest < ActiveSupport::TestCase
  test "name is required" do
    section = Section.new(name: "", subject: subjects(:one))
    assert_not section.valid?
    assert section.errors[:name].any?
  end

  test "subject is required" do
    section = Section.new(name: "Section C")
    assert_not section.valid?
    assert section.errors[:subject].any?
  end
end