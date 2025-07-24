class CreateProductInstallmentPlans < ActiveRecord::Migration[8.0]
  def change
    create_table :product_installment_plans do |t|
      t.references :product, null: false, foreign_key: true
      t.references :installment_plan, null: false, foreign_key: true

      t.timestamps
    end
  end
end
