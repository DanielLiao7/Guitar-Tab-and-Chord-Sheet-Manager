json.extract! song, :id, :title, :user_id, :artist_id, :genre_id, :key, :time_signature, :bpm, :created_at, :updated_at
json.url song_url(song, format: :json)
