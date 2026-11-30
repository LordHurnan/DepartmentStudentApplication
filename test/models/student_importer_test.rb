require "test_helper"
require "csv"
require "tempfile"

class StudentImporterTest < ActiveSupport::TestCase
  def import_csv(rows)
    Tempfile.create(["students", ".csv"]) do |file|
      CSV.open(file.path, "w") do |csv|
        csv << %w[name year_level program department]
        rows.each { |row| csv << row }
      end

      upload = Struct.new(:original_filename, :path)
                    .new("students.csv", file.path)

      yield StudentImporter.new(upload).call
    end
  end

  test "imports valid student records" do
    assert_difference("Student.count", 1) do
      import_csv([
        ["Test Student", "2", "BSCS", departments(:one).name]
      ]) do |result|
        assert_equal 1, result.imported
        assert_empty result.skipped
      end
    end
  end

  test "skips invalid records and reports validation errors" do
    assert_no_difference("Student.count") do
      import_csv([
        ["Invalid Student", "8", "BSCS", departments(:one).name]
      ]) do |result|
        assert_equal 0, result.imported
        assert_equal 1, result.skipped.length
        assert_match(/Year level/, result.skipped.first)
      end
    end
  end
end