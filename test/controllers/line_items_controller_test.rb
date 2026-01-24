require "test_helper"

class LineItemsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @line_item = line_items(:one)
  end

  test "should create line_item" do
    assert_difference("LineItem.count") do
      post line_items_url, params: { product_id: products(:one).id }
    end

    follow_redirect!
    assert_select "h1", "Your Cart"
  end

  test "should update line_item" do
    patch line_item_url(@line_item), params: { line_item: { quantity: 2 } }
    assert_redirected_to cart_url(@line_item.cart)
  end

  test "should destroy line_item" do
    assert_difference("LineItem.count", -1) do
      delete line_item_url(@line_item)
    end

    assert_redirected_to cart_url(@line_item.cart)
  end
end
