class FoodsController < ApplicationController
  before_action :set_food, only: %i[ show ]

  # GET /foods/1 or /foods/1.json
  def show
  end

  def autocomplete
    query = params[:query].to_s.downcase.strip.gsub(/\s+/, " ").unicode_normalize(:nfc)
    @foods = query.length > 2 ? Food.where("LOWER(name) LIKE ?", "%#{query}%").order(:name).limit(10) : Food.none
  end

  private
  def set_food
    @food = Food.find(params[:id])
  end
end
