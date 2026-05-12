class PetsController < ApplicationController
  def index
    @pets = Pet.all
    # render "index.html.erb"
  end

  def show
    @pet = Pet.find(params[:id])
  end

  # /pets/new
  def new
    # we need an empty instance for the form builder
    @pet = Pet.new
  end

  # we cant access it from the URL, we have to submit a form (no view)
  def create
    @pet = Pet.new(pet_params)
    if @pet.save
      redirect_to pet_path(@pet)
    else
      # display the form again
      render :new, status: :unprocessable_entity
    end
  end

  private

  def pet_params
    # whitelisting the attributes the user can give me in the form
    params.require(:pet).permit(:name, :location, :species, :found_on)
  end
end
