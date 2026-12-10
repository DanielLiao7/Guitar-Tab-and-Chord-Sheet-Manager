class CreateSheetTypes < ActiveRecord::Migration[8.1]
  def change
    create_table :sheet_types do |t|
      t.string :type

      t.timestamps
    end
  end
end
