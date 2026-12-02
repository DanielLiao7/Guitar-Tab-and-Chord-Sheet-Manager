class CreateSheets < ActiveRecord::Migration[8.1]
  def change
    create_table :sheets do |t|
      t.references :song, null: false, foreign_key: true
      t.string :capo
      t.string :tuning
      t.string :key
      t.string :time_signature
      t.integer :bpm
      t.string :notes
      t.text :content

      t.timestamps
    end
  end
end
