# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require 'faker'

Review.destroy_all
Restaurant.destroy_all

# reseta auto-increment no SQLite
ActiveRecord::Base.connection.execute("DELETE FROM sqlite_sequence WHERE name='restaurants';")
ActiveRecord::Base.connection.execute("DELETE FROM sqlite_sequence WHERE name='reviews';")

10.times do
  restaurant = Restaurant.create!(
    name: Faker::Restaurant.name,
    address: Faker::Address.full_address,
    phone_number: Faker::PhoneNumber.phone_number,
    category: [ "chinese", "italian", "japanese", "french", "belgian" ].sample,
    image_url: "https://loremflickr.com/640/480/restaurant?random=#{rand(1000)}"
  )

  2.times do
    restaurant.reviews.create!(
      content: Faker::Restaurant.review,
      rating: rand(0..5)
    )
  end
end
