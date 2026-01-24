class Cart < ApplicationRecord
  has_many :line_items, dependent: :destroy

  def add_product(product, quantity_to_add = 1)
    current_item = line_items.find_by(product_id: product.id)

    if current_item
      current_item.quantity += quantity_to_add.to_i
    else
      current_item = line_items.build(product_id: product.id, quantity: quantity_to_add.to_i)
    end

    current_item
  end

  def total_price
    line_items.to_a.sum { |item| item.total_price }
  end
end
