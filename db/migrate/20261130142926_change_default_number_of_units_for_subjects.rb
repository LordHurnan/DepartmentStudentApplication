class ChangeDefaultNumberOfUnitsForSubjects < ActiveRecord::Migration[8.1]
  def change
    change_column_default :subjects, :number_of_units, from: 0, to: 1
  end
end