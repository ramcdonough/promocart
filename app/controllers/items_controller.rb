class ItemsController < ApplicationController
  def index
    @items = Item.all
    
    # Apply category filter if present
    if params[:category_id].present?
      @items = @items.where(category_id: params[:category_id])
    end
    
    # Apply brand filter if present
    if params[:brand_id].present?
      @items = @items.where(brand_id: params[:brand_id])
    end
    
  end

  def show
    @item = Item.find(params[:id])
  end
end
