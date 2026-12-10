class AddNameToSheets < ActiveRecord::Migration[8.1]
  def change
    add_column :sheets, :name, :string
  end
end
