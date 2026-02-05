# Create an Admin User
admin = User.find_or_create_by!(email: "admin@ncsu.edu") do |user|
  user.name = "Admin User"
  user.username = "admin"
  user.password = "teampvr"
  user.password_confirmation = "teampvr"
  user.admin = true
end

# Create an Admin-Owned Credit Card
admin_credit_card = CreditCard.find_or_create_by!(card_number: "4111111111111111") do |card|
  card.user = admin
  card.expiry_date = "12/30"   # Adjust as needed
  card.cvv = "123"             # Adjust as needed
end

# Create Movies with required fields
movies = [
  { title: "Inception", genre: "Sci-Fi", duration: 148, language: "English", release_date: "2010-07-16", rating: "PG-13" },
  { title: "Interstellar", genre: "Sci-Fi", duration: 169, language: "English", release_date: "2014-11-07", rating: "PG-13" },
  { title: "The Dark Knight", genre: "Action", duration: 152, language: "English", release_date: "2008-07-18", rating: "PG-13" }
]

movies.each do |movie_data|
  Movie.find_or_create_by!(title: movie_data[:title]) do |movie|
    movie.genre = movie_data[:genre]
    movie.duration = movie_data[:duration]
    movie.language = movie_data[:language]
    movie.release_date = movie_data[:release_date]
    movie.rating = movie_data[:rating]
    movie.save! # Ensure validation is passed before saving
  end
end

# Find movies to create shows
inception = Movie.find_by(title: "Inception")
interstellar = Movie.find_by(title: "Interstellar")
dark_knight = Movie.find_by(title: "The Dark Knight")

# Create Showings
shows = [
  { movie: inception, date: Date.today, time: "18:00", seats_available: 100, ticket_price: 12.99 },
  { movie: inception, date: Date.today, time: "21:00", seats_available: 100, ticket_price: 12.99 },
  { movie: interstellar, date: Date.tomorrow, time: "19:30", seats_available: 80, ticket_price: 14.99 },
  { movie: dark_knight, date: Date.today, time: "20:00", seats_available: 120, ticket_price: 10.99 }
]

shows.each do |show_data|
  Show.find_or_create_by!(movie: show_data[:movie], date: show_data[:date], time: show_data[:time]) do |show|
    show.seats_available = show_data[:seats_available]
    show.ticket_price = show_data[:ticket_price]
    show.save!
  end
end

puts "✅ Seeding completed! Movies, Shows, and Admin Credit Card have been added successfully!"