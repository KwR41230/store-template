require "application_system_test_case"

class PurchasingTest < ApplicationSystemTestCase
  setup do
    @product = products(:one)
    # Ensure initial inventory
    @product.update!(inventory_count: 10)
  end

  test "buying a product reduces inventory" do
    visit root_url
    
    # Navigate to product page (assuming there is a link or we click the image)
    click_on @product.name
    
    # Add to cart
    click_on "Add to Cart"
    
    # Wait for the drawer to slide in
    assert_selector "h2", text: "YOUR CART"
    assert_text "Item added to cart"
    
    # Proceed to Checkout
    click_on "Checkout"
    
    # Fill in Order Form
    fill_in "Name", with: "System Buyer"
    fill_in "Email", with: "buyer@example.com"
    fill_in "Street Address", with: "123 Test Lane"
    fill_in "City", with: "Testville"
    fill_in "State", with: "TS"
    fill_in "Zip Code", with: "12345"
    fill_in "Country", with: "US"
    
    # Submit Order
    click_on "Proceed to Payment"
    
    # Verify Success Message
    assert_text "Thank you for your order!"
    
    # Verify Inventory Reduction in Database
    assert_equal 9, @product.reload.inventory_count
  end
end
