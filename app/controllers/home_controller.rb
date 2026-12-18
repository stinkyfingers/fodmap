class HomeController < ApplicationController
  def index
  end

  def search
    @query = params[:query]
    food = FoodLookup.call(@query)
    redirect_to food
  end
end
