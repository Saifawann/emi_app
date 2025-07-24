class Product < ApplicationRecord
  belongs_to :category, optional: :true
  has_many :product_installment_plans
  has_many :installment_plans, through: :product_installment_plans
end
