class Cart < ApplicationRecord
  has_many :cart_items, dependent: :destroy
  has_many :items, through: :cart_items
  
  after_save :calculate_best_promotions
  
  # Add item to cart
  def add_item(item, quantity = 1, weight = nil)
    current_item = cart_items.find_by(item: item)
    
    if current_item
      # Update existing cart item
      if item.sold_by == 'quantity'
        current_item.quantity += quantity
      else # sold by weight
        current_item.weight = (current_item.weight || 0) + (weight || 0)
      end
      current_item.save
    else
      # Create new cart item
      cart_items.create(
        item: item, 
        quantity: item.sold_by == 'quantity' ? quantity : nil,
        weight: item.sold_by == 'weight' ? weight : nil
      )
    end
  end

  # Remove an item from the cart
  def remove_item(item)
    current_item = cart_items.find_by(item: item)
    current_item&.destroy
  end
  
  # Update the quantity/weight of an item
  def update_item(item, quantity = nil, weight = nil)
    current_item = cart_items.find_by(item: item)
    return unless current_item
    
    if current_item.item.sold_by == 'quantity' && quantity
      if quantity <= 0
        remove_item(current_item)
      else
        current_item.quantity = quantity
      end
    elsif item.sold_by == 'weight' && weight
      if weight <= 0
        remove_item(current_item)
      else
        current_item.weight = weight
      end
    end
    
    current_item.save
  end
  
  # Calculate the best promotions for the cart
  def calculate_best_promotions
    # Return if there are no items in the cart
    return if cart_items.empty?
    
    # Calculate the best possible price for each item
    best_prices = {}
    best_promotions = {}
    
    cart_items.each do |cart_item|
      item = cart_item.item
      original_price = cart_item.total_price
      best_price = original_price
      best_promotion = nil
      
      # Get all applicable promotions for this item
      applicable_promotions = item.all_applicable_promotions
      
      applicable_promotions.each do |promotion|
        promotion_price = apply_promotion(promotion, cart_item)
        
        if promotion_price < best_price
          best_price = promotion_price
          best_promotion = promotion
        end
      end
      
      best_prices[cart_item.id] = best_price
      best_promotions[cart_item.id] = best_promotion
    end
    
    # ensure each promotion is only applied once 
    # and that the promotion is applied to the item with the highest savings
    used_promotions = Set.new
    
    # Sort cart items by savings (highest to lowest)
    sorted_cart_items = cart_items.sort_by do |cart_item|
      promotion_id = best_promotions[cart_item.id]&.id
      savings = promotion_id ? (cart_item.total_price - best_prices[cart_item.id]) : 0
      -savings # Negative to sort in descending order
    end
    
    # Apply promotions, but skip if the promotion is already used
    sorted_cart_items.each do |cart_item|
      promotion = best_promotions[cart_item.id]
      
      if promotion.nil?
        # No promotion applicable, just use the original price
        cart_item.update(applied_price: cart_item.total_price, applied_promotion_id: nil)
      elsif used_promotions.include?(promotion.id)
        # This promotion is already used elsewhere, don't apply it again
        cart_item.update(applied_price: cart_item.total_price, applied_promotion_id: nil)
      else
        # Apply this promotion and mark it as used
        cart_item.update(applied_price: best_prices[cart_item.id], applied_promotion_id: promotion.id)
        used_promotions.add(promotion.id)
      end
    end
  end
  
  # Calculate total cart price
  def total_price
    cart_items.sum { |cart_item| cart_item.applied_price || cart_item.total_price }
  end

  private
  
  # Apply a specific promotion to calculate discounted price
  def apply_promotion(promotion, cart_item)
    case promotion.discount_type
    when 'flat_fee'
      [cart_item.total_price - promotion.discount_value, 0].max
    when 'percentage'
      cart_item.total_price * (1 - promotion.discount_value / 100.0)
    when 'buy_x_get_y'
      apply_buy_x_get_y_promotion(promotion, cart_item)
    when 'weight_threshold'
      apply_weight_threshold_promotion(promotion, cart_item)
    else
      cart_item.total_price
    end
  end
  
  def apply_buy_x_get_y_promotion(promotion, cart_item)
    return cart_item.total_price unless promotion.buy_x_quantity
    
    item = cart_item.item
    return cart_item.total_price unless item.sold_by == 'quantity'
    
    quantity = cart_item.quantity
    x = promotion.buy_x_quantity
    
    # Return regular price if the quantity doesn't meet the threshold
    return cart_item.total_price if quantity <= x
    
    # For every X items, 1 item gets the discount
    full_price_count = quantity
    discounted_items_count = (quantity / (x + 1)).floor
    
    # Calculate total price
    unit_price = item.price
    regular_price = (full_price_count - discounted_items_count) * unit_price
    discounted_price = discounted_items_count * unit_price * (1 - (promotion.discount_value / 100.0))
    
    regular_price + discounted_price
  end
  
  def apply_weight_threshold_promotion(promotion, cart_item)
    return cart_item.total_price unless promotion.weight_threshold
    
    item = cart_item.item
    return cart_item.total_price unless item.sold_by == 'weight'
    
    weight = cart_item.weight || 0
    threshold = promotion.weight_threshold
    
    return cart_item.total_price if weight < threshold
    
    # Apply discount to the entire weight if it's above the threshold
    unit_price = item.price
    weight * unit_price * (1 - promotion.discount_value / 100.0)
  end
end
