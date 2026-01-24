require "test_helper"

class OrdersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @order = orders(:one)
  end

  test "should get index" do
    get orders_url
    assert_response :success
  end

  test "should get new" do
    post line_items_url, params: { product_id: products(:one).id }
    get new_order_url
    assert_response :success
  end

  test "should create order" do
    assert_difference("Order.count") do
      post orders_url, params: { order: { address_line1: @order.address_line1, city: @order.city, country: @order.country, email: @order.email, name: @order.name, postal_code: @order.postal_code, state: @order.state, status: @order.status, stripe_payment_intent_id: @order.stripe_payment_intent_id } }
    end

    assert_redirected_to order_url(Order.last)
  end

  test "should show order" do
    get order_url(@order)
    assert_response :success
  end

  test "should get edit" do
    get edit_order_url(@order)
    assert_response :success
  end

  test "should update order" do
    patch order_url(@order), params: { order: { address_line1: @order.address_line1, city: @order.city, country: @order.country, email: @order.email, name: @order.name, postal_code: @order.postal_code, state: @order.state, status: @order.status, stripe_payment_intent_id: @order.stripe_payment_intent_id } }
    assert_redirected_to order_url(@order)
  end

  test "should destroy order" do
    assert_difference("Order.count", -1) do
      delete order_url(@order)
    end

    assert_redirected_to orders_url
  end
end
