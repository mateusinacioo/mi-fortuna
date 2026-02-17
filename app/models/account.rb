class Account < ApplicationRecord
  belongs_to :user

  has_many :cards, dependent: :restrict_with_error
  has_many :incomes, dependent: :nullify

  PREDEFINED_TYPES = [ "Carteira", "Poupança", "Investimento" ].freeze

  BANKS = {
    "nubank" => "Nubank",
    "c6" => "C6 Bank",
    "inter" => "Banco Inter",
    "bradesco" => "Bradesco",
    "itau" => "Itaú",
    "santander" => "Santander",
    "banco-do-brasil" => "Banco do Brasil",
    "caixa" => "Caixa Econômica",
    "mercado-pago" => "Mercado Pago",
    "picpay" => "PicPay",
    "btg-pactual" => "BTG Pactual",
    "sicoob" => "Sicoob",
    "sicredi" => "Sicredi",
    "neon" => "Neon",
    "original" => "Banco Original",
    "rico" => "Rico"
  }.freeze

  validates :name, presence: true, uniqueness: { scope: :user_id }
  validates :account_type, presence: true

  scope :search_by_name, ->(term) { where("name ILIKE ?", "%#{term}%") if term.present? }

  def icon_path
    icon.present? ? "banks/#{icon}.svg" : nil
  end
end
