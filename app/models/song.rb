class Song < ApplicationRecord
  belongs_to :user
  belongs_to :artist
  belongs_to :genre

  has_many :sheets
end
