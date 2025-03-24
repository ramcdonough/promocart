class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  
  helper_method :current_cart
  
  private
  
  def current_cart
    # Create a new cart if none exists in session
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
