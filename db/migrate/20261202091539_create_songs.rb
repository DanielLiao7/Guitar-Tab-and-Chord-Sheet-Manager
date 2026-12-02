class CreateSongs < ActiveRecord::Migration[8.1]
  def change
    create_table :songs do |t|
      t.string :title
      t.references :user, null: false, foreign_key: true
      t.references :artist, null: false, foreign_key: true
      t.references :genre, null: false, foreign_key: true
      t.string :key
      t.string :time_signature
      t.integer :bpm

      t.timestamps
    end
  end
end
