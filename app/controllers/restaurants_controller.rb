class RestaurantsController < ApplicationController
  def index
    @restaurants = Restaurant.all
  end

  def show
    @restaurant = Restaurant.find(params[:id])
    @review = Review.new
  end

  def new
    @restaurant = Restaurant.new
  end

  def edit
  end

  def create
    @restaurant = Restaurant.new(restaurant_params)

    if @restaurant.save
      redirect_to @restaurant, notice: "Restaurant was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
     @restaurant = Restaurant.find(params[:id])
    if @restaurant.update(restaurant_params)
      redirect_to @restaurant, notice: "Restaurant was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
     @restaurant = Restaurant.find(params[:id])
    @restaurant.destroy!
    redirect_to restaurants_path, notice: "Restaurant was successfully destroyed.", status: :see_other
  end
  private
    def restaurant_params
      params.expect(restaurant: [ :name, :address, :phone_number, :category ])
    end
end
