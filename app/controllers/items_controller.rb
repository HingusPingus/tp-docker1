class ItemsController < ApplicationController
  # GET /items
  def index
    items = Item.all.select(:id, :nombre, :created_at)
    render json: items, status: :ok
  end

  # POST /items
  def create
    item = Item.new(item_params)
    if item.save
      render json: item.slice(:id, :nombre, :created_at), status: :created
    else
      render json: { errors: item.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def item_params
    params.require(:item).permit(:nombre)
  end
end
