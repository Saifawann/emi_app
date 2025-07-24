# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_06_28_122711) do
  create_table "categories", force: :cascade do |t|
    t.string "title"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "customers", force: :cascade do |t|
    t.string "name"
    t.string "address"
    t.string "phone"
    t.string "id_no"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "installment_plans", force: :cascade do |t|
    t.date "data"
    t.integer "duration"
    t.string "monthly_installment"
    t.integer "customer_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id"], name: "index_installment_plans_on_customer_id"
  end

  create_table "product_installment_plans", force: :cascade do |t|
    t.integer "product_id", null: false
    t.integer "installment_plan_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["installment_plan_id"], name: "index_product_installment_plans_on_installment_plan_id"
    t.index ["product_id"], name: "index_product_installment_plans_on_product_id"
  end

  create_table "products", force: :cascade do |t|
    t.string "product_code"
    t.string "title"
    t.string "barcode"
    t.decimal "cost_price"
    t.decimal "selling_price"
    t.integer "category_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_products_on_category_id"
  end

  create_table "transactions", force: :cascade do |t|
    t.date "date"
    t.decimal "amount"
    t.decimal "remaining_amount"
    t.integer "installment_plan_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["installment_plan_id"], name: "index_transactions_on_installment_plan_id"
  end

  add_foreign_key "installment_plans", "customers"
  add_foreign_key "product_installment_plans", "installment_plans"
  add_foreign_key "product_installment_plans", "products"
  add_foreign_key "products", "categories"
  add_foreign_key "transactions", "installment_plans"
end
