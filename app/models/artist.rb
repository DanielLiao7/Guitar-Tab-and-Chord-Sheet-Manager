class Artist < ApplicationRecord
  has_many :songs, dependent: :restrict_with_error
end
