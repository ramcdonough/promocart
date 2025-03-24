class AddAppliedPromotionIdToCartItems < ActiveRecord::Migration[8.0]
  def change
    add_column :cart_items, :applied_promotion_id, :integer
  end
end
