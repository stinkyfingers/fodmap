class AddDetailsToCategory < ActiveRecord::Migration[8.1]
  def change
    add_column :categories, :code, :string
    add_column :categories, :fodmap_group, :string
    add_column :categories, :nullable, :string
  end
end
