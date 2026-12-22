class AddUniqueIndexOnLowerNameToFoods < ActiveRecord::Migration[8.1]
  def change
    add_index :foods, "LOWER(name)", unique: true, name: "index_foods_on_lower_name"
  end
end
