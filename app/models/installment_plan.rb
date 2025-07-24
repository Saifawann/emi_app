class InstallmentPlan < ApplicationRecord
  belongs_to :customer
  has_many :transactions
  has_many :product_installment_plans
  has_many :products, through: :product_installment_plans
end
