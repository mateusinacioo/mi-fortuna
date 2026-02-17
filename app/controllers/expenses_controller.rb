class ExpensesController < ApplicationController
  include SidebarData

  before_action :set_expense, only: %i[update destroy]
  before_action :set_period, :set_sidebar_data, only: [ :index ]

  def index
    # Dados para aba detalhada
    @expenses = current_user.expenses.by_month(@year, @month).order(purchase_date: :desc, name: :asc)
    @expenses = @expenses.search_by_name(params[:search]) if params[:search].present?
    @total = current_user.expenses.by_month(@year, @month).sum(:value)
    @categories = current_user.categories.active.order(:name)

    # Dados para aba visão geral (agrupado por categoria)
    @expenses_by_category = current_user.expenses
      .by_month(@year, @month)
      .joins(:category)
      .group("categories.id", "categories.name")
      .select("categories.id as category_id, categories.name as category_name, SUM(expenses.value) as total_spent")
      .order("categories.name")

    @budgets_by_category = CategoryBudget.joins(:category)
      .where(categories: { user_id: current_user.id })
      .where(year: @year, month: @month)
      .index_by(&:category_id)

    @total_budget = @budgets_by_category.values.sum(&:value)
  end

  def create
    @expense = current_user.expenses.build(expense_params)

    if @expense.save
      redirect_to expenses_path(year: @expense.purchase_date.year, month: @expense.purchase_date.month),
                  notice: t("expenses.flash.created")
    else
      redirect_to expenses_path, alert: @expense.errors.full_messages.join(", ")
    end
  end

  def update
    if @expense.update(expense_params)
      redirect_to expenses_path(year: @expense.purchase_date.year, month: @expense.purchase_date.month),
                  notice: t("expenses.flash.updated")
    else
      redirect_to expenses_path, alert: @expense.errors.full_messages.join(", ")
    end
  end

  def destroy
    year = @expense.purchase_date.year
    month = @expense.purchase_date.month
    @expense.destroy!
    redirect_to expenses_path(year: year, month: month), status: :see_other, notice: t("expenses.flash.destroyed")
  end

  private

  def set_expense
    @expense = current_user.expenses.find(params[:id])
  end

  def expense_params
    permitted = params.require(:expense).permit(
      :name, :value, :category_id, :purchase_date,
      :status, :recurring, :recurring_count, :recurring_interval
    )
    permitted[:value] = parse_currency(permitted[:value]) if permitted[:value].present?
    permitted
  end

  def parse_currency(value)
    value.to_s.gsub(".", "").gsub(",", ".").to_d
  end
end
