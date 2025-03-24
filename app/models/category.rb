class Category < ApplicationRecord
  has_many :items
  #Categories can have many promotions
  has_many :promotion_items, as: :promotable #polymorphic association
  has_many :promotions, through: :promotion_items

  validates :name, presence: true
end
