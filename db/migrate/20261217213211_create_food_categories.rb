class CreateFoodCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :food_categories do |t|
      t.references :category, null: false, foreign_key: true
      t.references :food, null: false, foreign_key: true

      t.timestamps
    end
  end
end
