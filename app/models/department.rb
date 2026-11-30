class Department < ApplicationRecord
  has_many :students, dependent: :restrict_with_error
  has_many :teachers, dependent: :restrict_with_error
  has_many :laboratories, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: { case_sensitive: false }

  def display_info
    "#{name} (#{students_count} students, #{teachers_count} teachers, #{laboratory} labs)"
  end

  def self.ransackable_attributes(auth_object = nil)
  %w[id name]
  end
end