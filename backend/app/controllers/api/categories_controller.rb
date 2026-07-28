class Api::CategoriesController < ApplicationController
  def index
    categories = Category.order(:name)
    render json: categories
  end

  def create
    category = Category.new category_params

    render json: { errors: category.errors.full_messages }, status: :unprocessable_content
  end

  private

  def category_params
    params.require(:category).permit(:name)
  end
end
