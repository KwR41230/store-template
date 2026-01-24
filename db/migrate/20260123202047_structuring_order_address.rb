class StructuringOrderAddress < ActiveRecord::Migration[8.1]
  def change
    remove_column :orders, :address, :text
    
    add_column :orders, :address_line1, :string
    add_column :orders, :address_line2, :string
    add_column :orders, :city, :string
    add_column :orders, :state, :string
    add_column :orders, :postal_code, :string
    add_column :orders, :country, :string
  end
end