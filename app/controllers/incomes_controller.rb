class IncomesController < ApplicationController
  include SidebarData

  before_action :set_income, only: %i[update destroy]
  before_action :set_period, :set_sidebar_data, only: [ :index ]

  def index
    @incomes = current_user.incomes.includes(:account).by_month(@year, @month).order(received_date: :desc, name: :asc)
    @incomes = @incomes.search_by_name(params[:search]) if params[:search].present?
    @total = current_user.incomes.by_month(@year, @month).sum(:value)
    @accounts = current_user.accounts.order(name: :asc)
  end

  def create
    @income = current_user.incomes.build(income_params)

    if @income.save
      redirect_to incomes_path(year: @income.received_date.year, month: @income.received_date.month),
                  notice: t("incomes.flash.created")
    else
      redirect_to incomes_path, alert: @income.errors.full_messages.join(", ")
    end
  end

  def update
    if @income.update(income_params)
      redirect_to incomes_path(year: @income.received_date.year, month: @income.received_date.month),
                  notice: t("incomes.flash.updated")
    else
      redirect_to incomes_path, alert: @income.errors.full_messages.join(", ")
    end
  end

  def destroy
    year = @income.received_date.year
    month = @income.received_date.month
    @income.destroy!
    redirect_to incomes_path(year: year, month: month), status: :see_other, notice: t("incomes.flash.destroyed")
  end

  private

  def set_income
    @income = current_user.incomes.find(params[:id])
  end

  def income_params
    permitted = params.require(:income).permit(:name, :value, :received_date, :account_id, :recurring, :recurring_count, :recurring_interval)
    permitted[:value] = parse_currency(permitted[:value]) if permitted[:value].present?
    permitted
  end

  def parse_currency(value)
    value.to_s.gsub(".", "").gsub(",", ".").to_d
  end
end
