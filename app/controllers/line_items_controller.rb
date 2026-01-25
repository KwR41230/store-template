class LineItemsController < ApplicationController
  include CurrentCart
  allow_unauthenticated_access
  before_action :set_cart, only: %i[ create ]

  # GET /line_items or /line_items.json
  def index
    @line_items = LineItem.all
  end

  # GET /line_items/1 or /line_items/1.json
  def show
  end

  # GET /line_items/new
  def new
    @line_item = LineItem.new
  end

  # GET /line_items/1/edit
  def edit
  end

  # POST /line_items or /line_items.json
  def create
    product = Product.find(params[:product_id])
    @line_item = @cart.add_product(product)

    respond_to do |format|
      if @line_item.save
        format.turbo_stream { flash.now[:notice] = "Item added to cart" }
        format.html { redirect_to @line_item.cart, notice: "Item added to cart" }
        format.json { render :show, status: :created, location: @line_item }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @line_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /line_items/1
  def update
    @line_item = LineItem.find(params[:id])
    if @line_item.update(line_item_params)
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: [
            turbo_stream.update("line_item_total_#{@line_item.id}", view_context.number_to_currency(@line_item.total_price)),
            turbo_stream.update("cart_total", view_context.number_to_currency(@line_item.cart.total_price)),
            turbo_stream.update("cart-nav-link", partial: "layouts/cart_link", locals: { cart: @line_item.cart })
          ]
        end
        format.html { redirect_to cart_path(@line_item.cart), notice: "Cart updated." }
      end
    else
      redirect_to cart_path(@line_item.cart), alert: "Could not update cart."
    end
  end

  # DELETE /line_items/1
  def destroy
    @line_item = LineItem.find(params[:id])
    @cart = @line_item.cart
    @line_item.destroy

    respond_to do |format|
      format.html { redirect_to cart_path(@cart), notice: "Item removed." }
      format.turbo_stream
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_line_item
      @line_item = LineItem.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def line_item_params
      params.require(:line_item).permit(:quantity)
    end
end
