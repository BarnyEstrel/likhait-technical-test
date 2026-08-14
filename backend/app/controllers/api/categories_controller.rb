class Api::CategoriesController < ApplicationController
  def index
    categories = Category.order(:name)
    render json: categories
  end

  def create
    category_param = params.require(:category).permit(:name)
    categories = Category.new(category_param)

    if categories.save
      render json: format_category(categories), status: :created
    else
      render json: { errors: categories.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def format_category(category)
    {
      name: category.name
    }
  end
end
