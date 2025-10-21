class CreateProperties < ActiveRecord::Migration[8.0]
  def change
    create_table :properties do |t|
      t.string :address
      t.decimal :price
      t.string :listing_type
      t.integer :bedrooms
      t.references :agent, null: false, foreign_key: true

      t.timestamps
    end
  end
end
