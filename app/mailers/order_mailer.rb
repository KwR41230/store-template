class OrderMailer < ApplicationMailer
  def confirmation
    @order = params[:order]
    @line_items = @order.line_items

    mail to: @order.email, subject: "Kevin's Store Order Confirmation (##{@order.id})"
  end
end
