puts "Cleaning my DB...."
Pet.destroy_all

puts "Creating pets..."
30.times do
  pet = Pet.new(
    name: Faker::Games::Pokemon.name,
    location: Faker::Address.street_address,
    species: Pet::SPECIES.sample,
    found_on: Date.today - rand(1..10)
  )
  pet.save
  # this will throw an error message if it doesnt save
end

puts "... created #{Pet.count} pets."
# class Faker
#   class Games
#   end
# end
# Faker::Games
