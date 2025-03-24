class Item < ApplicationRecord
  belongs_to :brand
  belongs_to :category
  has_many :cart_items
  has_many :carts, through: :cart_items
  has_many :promotion_items, as: :promotable
  has_many :promotions, through: :promotion_items

  validates :name, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
  validates :sold_by, inclusion: { in: %w[weight quantity] }
  validates :weight, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  # Get applicable direct promotions
  def applicable_promotions(current_time = Time.current)
    promotions.where('start_time <= ? AND (end_time IS NULL OR end_time >= ?)', 
                  current_time, current_time)
  end

  # Get applicable category-level promotions
  def applicable_category_promotions(current_time = Time.current)
    category.promotions.where('start_time <= ? AND (end_time IS NULL OR end_time >= ?)', 
                            current_time, current_time)
  end

  # Get all applicable promotions (both item, and category)
  def all_applicable_promotions(current_time = Time.current)
    (applicable_promotions(current_time) + applicable_category_promotions(current_time)).uniq
  end
end
