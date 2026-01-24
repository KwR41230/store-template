json.extract! order, :id, :name, :email, :address, :status, :stripe_payment_intent_id, :created_at, :updated_at
json.url order_url(order, format: :json)
