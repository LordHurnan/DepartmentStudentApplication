class Subject < ApplicationRecord
  belongs_to :teacher
  has_many :sections, dependent: :destroy, inverse_of: :subject

  validates :name, presence: true
  validates :number_of_units, numericality: { only_integer: true, greater_than: 0 }
  validates :per_unit_rate, numericality: { greater_than_or_equal_to: 0 }

  after_create :update_teacher_salary
  after_update :update_after_change
  before_destroy :store_teacher
  after_destroy :update_stored_teacher_salary

  def self.ransackable_attributes(auth_object = nil)
    %w[name teacher_id number_of_units per_unit_rate section_count]
  end

  def self.ransackable_associations(auth_object = nil)
    %w[teacher sections]
  end

  private

  def update_after_change
    if saved_change_to_number_of_units?
      teacher&.update_monthly_salary
    end

    if saved_change_to_number_of_units? || saved_change_to_per_unit_rate?
      update_enrolled_students
    end
  end

  def update_enrolled_students
    sections.includes(classlists: :student).each do |section|
      section.classlists.each do |classlist|
        update_student_totals(classlist.student)
      end
    end
  end

  def update_student_totals(student)
    subject_count = student.classlists.count

    number_of_units = student.classlists.sum do |classlist|
      classlist.section.subject.number_of_units
    end

    tuition_fee = student.classlists.sum do |classlist|
      subject = classlist.section.subject
      subject.number_of_units * subject.per_unit_rate
    end

    student.update_columns(
      subject_count: subject_count,
      number_of_units: number_of_units,
      tuition_fee: tuition_fee
    )
  end

  def update_teacher_salary
    teacher&.update_monthly_salary
  end

  def store_teacher
    @subject_teacher = teacher
  end

  def update_stored_teacher_salary
    @subject_teacher&.update_monthly_salary
  end
end