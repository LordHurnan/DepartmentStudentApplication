class AddDataIntegrityConstraints < ActiveRecord::Migration[8.1]
  def up
    # teachers
    change_column_null :teachers, :email, false
    add_index :teachers, :email, unique: true
    change_column_null :teachers, :per_unit_rate, false, 0
    add_check_constraint :teachers, "per_unit_rate >= 0", name: "teachers_per_unit_rate_nonneg"

    # students (the fourth argument replaces any NULL with 0 first)
    change_column_null :students, :year_level, false
    add_check_constraint :students, "year_level BETWEEN 1 AND 5", name: "students_year_level_range"
    change_column_null :students, :tuition_fee, false, 0
    change_column_null :students, :number_of_units, false, 0
    change_column_null :students, :subject_count, false, 0
    add_check_constraint :students, "tuition_fee >= 0", name: "students_tuition_fee_nonneg"
    add_check_constraint :students, "number_of_units >= 0", name: "students_units_nonneg"
    add_check_constraint :students, "subject_count >= 0", name: "students_subject_count_nonneg"

    # subjects
    change_column_null :subjects, :number_of_units, false, 1
    change_column_null :subjects, :per_unit_rate, false, 0
    add_check_constraint :subjects, "number_of_units > 0", name: "subjects_units_positive"
    add_check_constraint :subjects, "per_unit_rate >= 0", name: "subjects_per_unit_rate_nonneg"

    # departments and enrollment
    add_index :departments, :name, unique: true
    add_index :classlists, [:student_id, :section_id], unique: true,
              name: "index_classlists_on_student_and_section"

    # users.role: only the values the model's enum allows
    add_check_constraint :users, "role IN ('user','admin')", name: "users_role_valid"
  end

  def down
    remove_check_constraint :users, name: "users_role_valid"

    remove_index :classlists, name: "index_classlists_on_student_and_section"
    remove_index :departments, :name

    remove_check_constraint :subjects, name: "subjects_per_unit_rate_nonneg"
    remove_check_constraint :subjects, name: "subjects_units_positive"
    change_column_null :subjects, :per_unit_rate, true
    change_column_null :subjects, :number_of_units, true

    remove_check_constraint :students, name: "students_subject_count_nonneg"
    remove_check_constraint :students, name: "students_units_nonneg"
    remove_check_constraint :students, name: "students_tuition_fee_nonneg"
    change_column_null :students, :subject_count, true
    change_column_null :students, :number_of_units, true
    change_column_null :students, :tuition_fee, true
    remove_check_constraint :students, name: "students_year_level_range"
    change_column_null :students, :year_level, true

    remove_check_constraint :teachers, name: "teachers_per_unit_rate_nonneg"
    change_column_null :teachers, :per_unit_rate, true
    remove_index :teachers, :email
    change_column_null :teachers, :email, true
  end
end