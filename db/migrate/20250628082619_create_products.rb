class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string :product_code
      t.string :title
      t.string :barcode
      t.decimal :cost_price
      t.decimal :selling_price
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end
  end
end
