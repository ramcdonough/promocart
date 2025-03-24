class PromotionItem < ApplicationRecord
  belongs_to :promotion
  belongs_to :promotable, polymorphic: true
  
  validates :promotable_id, uniqueness: { scope: [:promotion_id, :promotable_type] }
end
