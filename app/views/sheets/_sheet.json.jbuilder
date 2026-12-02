json.extract! sheet, :id, :song_id, :capo, :tuning, :key, :time_signature, :bpm, :notes, :content, :created_at, :updated_at
json.url sheet_url(sheet, format: :json)
