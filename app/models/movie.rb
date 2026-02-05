class Movie < ApplicationRecord
  has_one_attached :poster

  has_many :shows, dependent: :destroy

  validates :title, :genre, :description, :duration, :language, :rating, :release_date, presence: true
  validates :duration, numericality: { only_integer: true, greater_than: 0 }

  validate :poster_format

  private

  def poster_format
    return unless poster.attached?

    if !poster.content_type.in?(%w[image/jpeg image/png image/webp])
      errors.add(:poster, 'must be a JPEG, PNG, or WebP image')
    elsif poster.blob.byte_size > 5.megabytes
      errors.add(:poster, 'size must be less than 5MB')
    end
  end
end
