class Sheet < ApplicationRecord
  belongs_to :song
  belongs_to :sheet_type
end
