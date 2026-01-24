class Order < ApplicationRecord
  # Orders store customer shipping details and link to line items
  has_many :line_items, dependent: :destroy

  after_create :update_inventory

  def add_line_items_from_cart(cart)
    cart.line_items.each do |item|
      item.cart_id = nil
      line_items << item
    end
  end

  private

  def update_inventory
    line_items.each do |item|
      item.product.sell!(item.quantity)
    end
  end
end
