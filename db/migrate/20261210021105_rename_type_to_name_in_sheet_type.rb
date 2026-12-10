class RenameTypeToNameInSheetType < ActiveRecord::Migration[8.1]
  def change
    rename_column :sheet_types, :type, :name
  end
end
