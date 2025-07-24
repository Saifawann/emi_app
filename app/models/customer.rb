class Customer < ApplicationRecord
  has_many :installment_plans, dependent: :destroy
  has_many :transactions, through: :installment_plans
end
