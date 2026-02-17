class AccountsController < ApplicationController
  include SidebarData

  before_action :set_account, only: %i[update destroy]
  before_action :set_period, :set_sidebar_data, only: [ :index ]

  def index
    @accounts = current_user.accounts.order(name: :asc)
    @accounts = @accounts.search_by_name(params[:search]) if params[:search].present?
  end

  def create
    @account = current_user.accounts.build(account_params)

    if @account.save
      redirect_to accounts_path, notice: t("accounts.flash.created")
    else
      redirect_to accounts_path, alert: @account.errors.full_messages.join(", ")
    end
  end

  def update
    if @account.update(account_params)
      redirect_to accounts_path, notice: t("accounts.flash.updated")
    else
      redirect_to accounts_path, alert: @account.errors.full_messages.join(", ")
    end
  end

  def destroy
    @account.destroy!
    redirect_to accounts_path, status: :see_other, notice: t("accounts.flash.destroyed")
  end

  private

  def set_account
    @account = current_user.accounts.find(params[:id])
  end

  def account_params
    params.require(:account).permit(:name, :account_type, :icon)
  end
end
