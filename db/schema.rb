# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_11_30_142926) do
  create_table "classlists", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "section_id", null: false
    t.bigint "student_id", null: false
    t.datetime "updated_at", null: false
    t.index ["section_id"], name: "index_classlists_on_section_id"
    t.index ["student_id", "section_id"], name: "index_classlists_on_student_and_section", unique: true
    t.index ["student_id"], name: "index_classlists_on_student_id"
  end

  create_table "departments", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "laboratory", default: 0
    t.string "location"
    t.string "name"
    t.integer "students_count", default: 0
    t.integer "teachers_count", default: 0
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_departments_on_name", unique: true
  end

  create_table "laboratories", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "department_id", null: false
    t.string "location"
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["department_id"], name: "index_laboratories_on_department_id"
  end

  create_table "sections", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.string "room"
    t.integer "student_count", default: 0
    t.bigint "subject_id", null: false
    t.string "timeslot"
    t.datetime "updated_at", null: false
    t.index ["subject_id"], name: "index_sections_on_subject_id"
  end

  create_table "sessions", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "students", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "department_id", null: false
    t.string "faker_identifier"
    t.string "name"
    t.integer "number_of_units", default: 0, null: false
    t.string "program"
    t.string "slug"
    t.integer "subject_count", default: 0, null: false
    t.float "tuition_fee", limit: 53, default: 0.0, null: false
    t.datetime "updated_at", null: false
    t.integer "year_level", null: false
    t.index ["department_id"], name: "index_students_on_department_id"
    t.index ["slug"], name: "index_students_on_slug", unique: true
    t.check_constraint "`number_of_units` >= 0", name: "students_units_nonneg"
    t.check_constraint "`subject_count` >= 0", name: "students_subject_count_nonneg"
    t.check_constraint "`tuition_fee` >= 0", name: "students_tuition_fee_nonneg"
    t.check_constraint "`year_level` between 1 and 5", name: "students_year_level_range"
  end

  create_table "subjects", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.integer "number_of_units", default: 1, null: false
    t.float "per_unit_rate", limit: 53, default: 0.0, null: false
    t.integer "section_count", default: 0
    t.bigint "teacher_id", null: false
    t.datetime "updated_at", null: false
    t.index ["teacher_id"], name: "index_subjects_on_teacher_id"
    t.check_constraint "`number_of_units` > 0", name: "subjects_units_positive"
    t.check_constraint "`per_unit_rate` >= 0", name: "subjects_per_unit_rate_nonneg"
  end

  create_table "teachers", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "department_id", null: false
    t.string "email", null: false
    t.decimal "monthly_salary", precision: 10
    t.string "name"
    t.decimal "per_unit_rate", precision: 10, null: false
    t.string "slug"
    t.string "specialization"
    t.datetime "updated_at", null: false
    t.index ["department_id"], name: "index_teachers_on_department_id"
    t.index ["email"], name: "index_teachers_on_email", unique: true
    t.index ["slug"], name: "index_teachers_on_slug", unique: true
    t.check_constraint "`per_unit_rate` >= 0", name: "teachers_per_unit_rate_nonneg"
  end

  create_table "users", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.string "role", default: "user", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
    t.check_constraint "`role` in (_utf8mb4'user',_utf8mb4'admin')", name: "users_role_valid"
  end

  create_table "versions", charset: "utf8mb4", collation: "utf8mb4_general_ci", force: :cascade do |t|
    t.datetime "created_at"
    t.string "event", null: false
    t.bigint "item_id", null: false
    t.string "item_type", limit: 191, null: false
    t.text "object", size: :long
    t.string "whodunnit"
    t.index ["item_type", "item_id"], name: "index_versions_on_item_type_and_item_id"
  end

  add_foreign_key "classlists", "sections"
  add_foreign_key "classlists", "students"
  add_foreign_key "laboratories", "departments"
  add_foreign_key "sessions", "users"
  add_foreign_key "students", "departments"
  add_foreign_key "subjects", "teachers"
  add_foreign_key "teachers", "departments"
end
