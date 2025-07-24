json.extract! product, :id, :product_code, :title, :barcode, :cost_price, :selling_price, :category_id, :created_at, :updated_at
json.url product_url(product, format: :json)
