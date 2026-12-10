class AddSheetTypeToSheets < ActiveRecord::Migration[8.1]
  def change
    add_reference :sheets, :sheet_type, null: false, foreign_key: true
  end
end
