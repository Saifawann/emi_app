class Transaction < ApplicationRecord
  belongs_to :installment_plan
  has_one :customer, through: :installment_plan
end
