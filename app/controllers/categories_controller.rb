class CategoriesController < ApplicationController
  include SidebarData

  before_action :set_category, only: %i[update destroy]
  before_action :set_period, :set_sidebar_data, only: [ :index ]

  def index
    @categories = current_user.categories.order(name: :asc)
    @categories = @categories.where(status: params[:status]) if params[:status].present?
    @categories = @categories.search_by_name(params[:search]) if params[:search].present?
  end

  def create
    @category = current_user.categories.build(category_params)

    if @category.save
      render json: { success: true, category: @category }
    else
      render json: { success: false, errors: @category.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @category.update(category_params)
      render json: { success: true, category: @category }
    else
      render json: { success: false, errors: @category.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @category.destroy!
    redirect_to categories_path, status: :see_other, notice: t("categories.flash.destroyed")
  end

  private

  def set_category
    @category = current_user.categories.find(params[:id])
  end

  def category_params
    params.require(:category).permit(:name, :status)
  end
end
