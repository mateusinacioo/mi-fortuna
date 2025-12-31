class IncomesController < ApplicationController
  before_action :set_income, only: %i[update destroy]

  def index
    @incomes = current_user.incomes.order(name: :asc)
    @incomes = @incomes.search_by_name(params[:search]) if params[:search].present?
    @total = current_user.incomes.sum(:value)
  end

  def create
    @income = current_user.incomes.build(income_params)

    if @income.save
      render json: { success: true, income: @income }
    else
      render json: { success: false, errors: @income.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @income.update(income_params)
      render json: { success: true, income: @income }
    else
      render json: { success: false, errors: @income.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @income.destroy!
    redirect_to incomes_path, status: :see_other, notice: t("incomes.flash.destroyed")
  end

  private

  def set_income
    @income = current_user.incomes.find(params[:id])
  end

  def income_params
    params.require(:income).permit(:name, :value)
  end
end
