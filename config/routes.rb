Rails.application.routes.draw do
  # http_verb '/path', to: "controller#action", as: :prefix
  # I can see all found pets
  root to: "pets#index"
  get "/pets", to: "pets#index", as: :pets

  # add a found pet
  # need a route for our form
  get "/pets/new", to: "pets#new", as: :new_pet
  # we need a place to create the pet with the form data
  post "/pets", to: "pets#create" # it already has a prefix pets_path method: post

  # As a user I can see details about one found pet (when and where it was found)
  get "/pets/:id", to: "pets#show", as: :pet
end
