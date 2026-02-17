class CardsController < ApplicationController
  include SidebarData

  before_action :set_card, only: %i[update destroy]
  before_action :set_period, :set_sidebar_data, only: [ :index ]

  def index
    @cards = current_user.cards.includes(:account).order(name: :asc)
    @cards = @cards.search_by_name(params[:search]) if params[:search].present?
    @accounts = current_user.accounts.order(name: :asc)
  end

  def create
    @card = current_user.cards.build(card_params)

    if @card.save
      redirect_to cards_path, notice: t("cards.flash.created")
    else
      redirect_to cards_path, alert: @card.errors.full_messages.join(", ")
    end
  end

  def update
    if @card.update(card_params)
      redirect_to cards_path, notice: t("cards.flash.updated")
    else
      redirect_to cards_path, alert: @card.errors.full_messages.join(", ")
    end
  end

  def destroy
    @card.destroy!
    redirect_to cards_path, status: :see_other, notice: t("cards.flash.destroyed")
  end

  private

  def set_card
    @card = current_user.cards.find(params[:id])
  end

  def card_params
    permitted = params.require(:card).permit(:name, :due_day, :closing_day, :credit_limit, :brand, :account_id)
    permitted[:credit_limit] = parse_currency(permitted[:credit_limit]) if permitted[:credit_limit].present?
    permitted
  end

  def parse_currency(value)
    value.to_s.gsub(".", "").gsub(",", ".").to_d
  end
end
