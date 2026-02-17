class Category < ApplicationRecord
  belongs_to :user
  has_many :category_budgets, dependent: :destroy
  has_many :expenses, dependent: :restrict_with_error

  enum :status, { active: 0, inactive: 1 }

  validates :name, presence: true, uniqueness: { scope: :user_id }

  scope :search_by_name, ->(term) { where("name ILIKE ?", "%#{term}%") if term.present? }
end
