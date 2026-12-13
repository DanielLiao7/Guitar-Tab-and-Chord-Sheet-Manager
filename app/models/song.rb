class Song < ApplicationRecord
  belongs_to :user
  belongs_to :artist
  belongs_to :genre

  has_many :sheets, dependent: :restrict_with_error

  attr_accessor :artist_name
  attr_accessor :genre_name

  before_validation :get_artist_from_name
  before_validation :get_genre_from_name

  def artist_name
    if self.persisted?
      @artist_name || self.artist.name
    else
      @artist_name
    end
  end

  def genre_name
    if self.persisted?
      @genre_name || self.genre.name
    else
      @genre_name
    end
  end

  def get_artist_from_name
    if artist_name.present?
      self.artist = Artist.find_or_create_by!(:name => artist_name)
    end
  end

  def get_genre_from_name
    if genre_name.present?
      self.genre = Genre.find_or_create_by!(:name => genre_name)
    end
  end
end
