require "test_helper"

class OrderMailerTest < ActionMailer::TestCase
  test "confirmation" do
    order = orders(:one)
    # Ensure the order has line items for the test
    order.line_items.create(product: products(:one), quantity: 1)

    mail = OrderMailer.with(order: order).confirmation

    assert_equal "Kevin's Store Order Confirmation (##{order.id})", mail.subject
    assert_equal [ order.email ], mail.to
    assert_match order.name, mail.body.encoded
  end
end
