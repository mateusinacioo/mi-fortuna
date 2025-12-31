class BudgetsController < ApplicationController
  def index
    @year = params[:year]&.to_i || Date.current.year
    @month = params[:month]&.to_i || Date.current.month
    @categories = current_user.categories.active.order(:name)
    @budgets = CategoryBudget.joins(:category)
                             .where(categories: { user_id: current_user.id })
                             .where(year: @year, month: @month)
                             .index_by(&:category_id)
    @total_limit = CategoryBudget.joins(:category)
                                 .where(categories: { user_id: current_user.id, status: :active })
                                 .where(year: @year, month: @month)
                                 .sum(:value)
  end

  def update
    @year = params[:year].to_i
    @month = params[:month].to_i

    params[:budgets]&.each do |category_id, value|
      category = current_user.categories.find_by(id: category_id)
      next unless category

      budget = CategoryBudget.find_or_initialize_by(
        category_id: category_id,
        year: @year,
        month: @month
      )
      budget.value = value.to_s.gsub(".", "").gsub(",", ".").to_d
      budget.save
    end

    redirect_to budgets_path(year: @year, month: @month), notice: t("budgets.flash.updated")
  end

  def copy_previous
    @year = params[:year].to_i
    @month = params[:month].to_i

    previous_date = Date.new(@year, @month, 1) - 1.month
    previous_year = previous_date.year
    previous_month = previous_date.month

    previous_budgets = CategoryBudget.joins(:category)
                                     .where(categories: { user_id: current_user.id })
                                     .where(year: previous_year, month: previous_month)

    previous_budgets.each do |budget|
      CategoryBudget.find_or_create_by(
        category_id: budget.category_id,
        year: @year,
        month: @month
      ) do |new_budget|
        new_budget.value = budget.value
      end
    end

    redirect_to budgets_path(year: @year, month: @month), notice: t("budgets.flash.copied")
  end
end
