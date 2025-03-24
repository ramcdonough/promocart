class CartItemsController < ApplicationController
  before_action :set_cart
  after_action :recalculate_promotions, only: [:create, :update, :destroy]
  
  def create
    @item = Item.find(params[:item_id])
    
    if @item.sold_by == 'quantity'
      quantity = params[:quantity].to_i
      @cart.add_item(@item, quantity)
    else
      weight = params[:weight].to_f
      @cart.add_item(@item, nil, weight)
    end
    
    redirect_to cart_path
  end

  def update
    @item = Item.find(params[:item_id])
    
    if @item.sold_by == 'quantity'
      quantity = params[:quantity].to_i
      @cart.update_item(@item, quantity)
    else
      weight = params[:weight].to_f
      @cart.update_item(@item, nil, weight)
    end
    
    redirect_to cart_path
  end

  def destroy
    @item = Item.find(params[:item_id])
    @cart.remove_item(@item)
    
    redirect_to cart_path
  end
  
  private
  
  def set_cart
    @cart = current_cart
  end
  
  def recalculate_promotions
    @cart.calculate_best_promotions if @cart.cart_items.any?
  end
  
  def current_cart
    if session[:cart_id]
      Cart.find_by(id: session[:cart_id]) || create_cart
    else
      create_cart
    end
  end
  
  def create_cart
    cart = Cart.create
    session[:cart_id] = cart.id
    cart
  end
end
