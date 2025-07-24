class ProductInstallmentPlan < ApplicationRecord
  belongs_to :product
  belongs_to :installment_plan
end
