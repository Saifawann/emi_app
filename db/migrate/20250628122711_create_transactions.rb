class CreateTransactions < ActiveRecord::Migration[8.0]
  def change
    create_table :transactions do |t|
      t.date :date
      t.decimal :amount
      t.decimal :remaining_amount
      t.references :installment_plan, null: false, foreign_key: true

      t.timestamps
    end
  end
end
