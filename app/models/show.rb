class Show < ApplicationRecord
  belongs_to :movie
  belongs_to :screen

  has_many :tickets, dependent: :destroy

  validates :date, :time, :seats_available, :ticket_price, presence: true
  validates :date, presence:true
  validates :date, comparison: { greater_than_or_equal_to: ->(show) { show.movie.release_date }, message: "must be on or after the movie release date" }
  validates :seats_available, numericality: { greater_than_or_equal_to: 0 }
  
  scope :upcoming, -> { where("date >= ?", Date.today).order(:date, :time) }

  validate :screen_availability

  def available_seats
    seats_available - tickets.where(status: 'Booked').count
  end

  def screen_availability
    end_time = time + movie.duration.minutes  # Calculate current movie end time
  
    overlapping_shows = Show.joins(:movie)
                            .where(screen_id: screen_id, date: date)
                            .where.not(id: id)
                            .select { |s| 
                              show_end_time = s.time + s.movie.duration.minutes
                              (s.time < end_time && show_end_time > time) || (s.time == time)
                            }
  
    if overlapping_shows.any?
      movie_title = overlapping_shows.first.movie.title
      errors.add(:screen_id, "is already booked for '#{movie_title}' during this time slot")
    end
  end 
end
