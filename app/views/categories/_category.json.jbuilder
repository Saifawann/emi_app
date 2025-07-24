json.extract! category, :id, :title, :parent_categroy_id, :created_at, :updated_at
json.url category_url(category, format: :json)
