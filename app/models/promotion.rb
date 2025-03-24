class Promotion < ApplicationRecord
  has_many :promotion_items, dependent: :destroy
  has_many :item_promotables, through: :promotion_items, source: :promotable, source_type: 'Item'
  has_many :category_promotables, through: :promotion_items, source: :promotable, source_type: 'Category'
  
  validates :name, presence: true
  validates :discount_type, presence: true, inclusion: { in: %w[flat_fee percentage buy_x_get_y weight_threshold] }
  validates :discount_value, numericality: { greater_than_or_equal_to: 0 }
  validates :start_time, presence: true
  
  # Check if promotion is currently active
  def active?(time = Time.current)
    start_time <= time && (end_time.nil? || end_time >= time)
  end
  
  # Get all items that this promotion applies to (directly or via categories)
  def applicable_items
    items = item_promotables.to_a
    categories = category_promotables
    
    categories.each do |category|
      items.concat(category.items.to_a)
    end
    
    items.uniq
  end
  
end
