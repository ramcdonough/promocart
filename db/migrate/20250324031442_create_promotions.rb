class CreatePromotions < ActiveRecord::Migration[8.0]
  def change
    create_table :promotions do |t|
      t.string :name
      t.string :discount_type
      t.decimal :discount_value
      t.datetime :start_time
      t.datetime :end_time
      t.integer :buy_x_quantity
      t.integer :get_y_quantity
      t.decimal :weight_threshold

      t.timestamps
    end
  end
end
