class CreateInstallmentPlans < ActiveRecord::Migration[8.0]
  def change
    create_table :installment_plans do |t|
      t.date :data
      t.integer :duration
      t.string :monthly_installment
      t.references :customer, null: false, foreign_key: true

      t.timestamps
    end
  end
end
