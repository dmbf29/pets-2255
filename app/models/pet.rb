class Pet < ApplicationRecord
  # associations
  # validations
  validates :location, presence: true
  # we are going to specify WHICH species they can add
  SPECIES = [ "cat", "dog", "cow", "parrot", "pig" ]
  validates :species, inclusion: { in: SPECIES }
end

# Pet::SPECIES
