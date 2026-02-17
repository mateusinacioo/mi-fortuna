class Card < ApplicationRecord
  belongs_to :user
  belongs_to :account

  BRANDS = {
    "visa" => "Visa",
    "mastercard" => "Mastercard",
    "elo" => "Elo",
    "amex" => "American Express",
    "hipercard" => "Hipercard",
    "diners" => "Diners Club",
    "discover" => "Discover"
  }.freeze

  validates :name, presence: true, uniqueness: { scope: :user_id }
  validates :due_day, presence: true, numericality: { only_integer: true, in: 1..31 }
  validates :closing_day, presence: true, numericality: { only_integer: true, in: 1..31 }
  validates :credit_limit, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :brand, inclusion: { in: BRANDS.keys }, allow_blank: true

  scope :search_by_name, ->(term) { where("name ILIKE ?", "%#{term}%") if term.present? }

  def brand_icon_path
    brand.present? ? "brands/#{brand}.svg" : nil
  end

  def brand_label
    BRANDS[brand]
  end
end
