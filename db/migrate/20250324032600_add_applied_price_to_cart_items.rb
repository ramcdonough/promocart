class AddAppliedPriceToCartItems < ActiveRecord::Migration[8.0]
  def change
    add_column :cart_items, :applied_price, :decimal
  end
end
