json.extract! transaction, :id, :date, :amount, :remaining_amount, :installment_plan_id, :created_at, :updated_at
json.url transaction_url(transaction, format: :json)
