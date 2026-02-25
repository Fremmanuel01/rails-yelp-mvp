# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Cleaning database..."

Restaurant.destroy_all

puts "Creating restaurants..."

restaurants = [
  {
    name: "The Golden Spoon",
    address: "12 Alexanderplatz, Berlin, Germany",
    phone_number: "+49 30 12345678",
    category: "italian"
  },
  {
    name: "Sakura Delight",
    address: "45 Friedrichstraße, Berlin, Germany",
    phone_number: "+49 30 87654321",
    category: "japanese"
  },
  {
    name: "Le Petit Bistro",
    address: "8 Unter den Linden, Berlin, Germany",
    phone_number: "+49 30 56781234",
    category: "french"
  },
  {
    name: "Spice Route",
    address: "22 Potsdamer Platz, Berlin, Germany",
    phone_number: "+49 30 43218765",
    category: "belgian"
  },
  {
    name: "Dragon Wok",
    address: "30 Kurfürstendamm, Berlin, Germany",
    phone_number: "+49 30 99887766",
    category: "chinese"
  }
]

restaurants.each do |restaurant_attributes|
  Restaurant.create!(restaurant_attributes)
end

puts "Finished! Created #{Restaurant.count} restaurants."
