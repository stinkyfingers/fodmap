class CreateFoods < ActiveRecord::Migration[8.1]
  def change
    create_table :ratings do |t|
      t.integer :value
      t.string :description
    end
    create_table :foods do |t|
      t.string :name
      t.string :short_description
      t.string :long_description
      t.references :rating, null: false, foreign_key: true
      t.timestamps
    end
  end
end
