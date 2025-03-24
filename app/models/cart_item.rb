class CartItem < ApplicationRecord
  belongs_to :cart
  belongs_to :item
  belongs_to :applied_promotion, class_name: 'Promotion', optional: true
  
  validates :quantity, numericality: { greater_than: 0 }, if: -> { item.sold_by == 'quantity' }
  validates :weight, numericality: { greater_than: 0 }, if: -> { item.sold_by == 'weight' }
  
  # Calculate the total price without promotions
  def total_price
    if item.sold_by == 'quantity'
      item.price * quantity
    else # sold by weight
      item.price * weight
    end
  end
  
  # Get the final price with or without promotion
  def final_price
    applied_price || total_price
  end
  
  # Get the applied promotion name if one is applied
  def applied_promotion_name
    applied_promotion&.name
  end
  
  # Calculate savings from the applied promotion
  def promotion_savings
    return 0 unless applied_price
    total_price - applied_price
  end
end
