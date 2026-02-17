module SidebarData
  extend ActiveSupport::Concern

  private

  def set_period
    @year = params[:year]&.to_i || Date.current.year
    @month = params[:month]&.to_i || Date.current.month
  end

  def set_sidebar_data
    sidebar_year = @year || Date.current.year
    sidebar_month = @month || Date.current.month

    @sidebar = {
      year: sidebar_year,
      month: sidebar_month,
      budget_limit: calculate_budget_limit(sidebar_year, sidebar_month),
      total_expenses: calculate_total_expenses(sidebar_year, sidebar_month),
      total_incomes: calculate_total_incomes(sidebar_year, sidebar_month),
      wallet: 0
    }
    @sidebar[:wallet] = @sidebar[:total_incomes] - @sidebar[:total_expenses]
  end

  def calculate_budget_limit(year, month)
    current_user.categories.active
      .joins(:category_budgets)
      .where(category_budgets: { year: year, month: month })
      .sum("category_budgets.value")
  end

  def calculate_total_expenses(year, month)
    return 0 unless current_user.respond_to?(:expenses)
    current_user.expenses.by_month(year, month).sum(:value)
  rescue
    0
  end

  def calculate_total_incomes(year, month)
    current_user.incomes.by_month(year, month).sum(:value)
  rescue
    0
  end
end
