class CardsController < ApplicationController
  include SidebarData

  before_action :set_card, only: %i[update destroy]
  before_action :set_period, :set_sidebar_data, only: [ :index ]

  def index
    @cards = current_user.cards.order(name: :asc)
    @cards = @cards.search_by_name(params[:search]) if params[:search].present?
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
    params.require(:card).permit(:name, :due_day)
  end
end
