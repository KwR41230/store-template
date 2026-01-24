class Product < ApplicationRecord
  include Notifications

  has_one_attached :featured_image
  has_rich_text :description
  has_many :line_items

  validates :name, presence: true
  validates :inventory_count, numericality: { greater_than_or_equal_to: 0 }

  def sell!(quantity)
    decrement!(:inventory_count, quantity)
  end
end
