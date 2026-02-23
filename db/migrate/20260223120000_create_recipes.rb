class CreateRecipes < ActiveRecord::Migration[7.1]
  def change
    create_table :recipes do |t|
      t.string :name, null: false
      t.string :url
      t.text :notes

      t.timestamps
    end
  end
end
