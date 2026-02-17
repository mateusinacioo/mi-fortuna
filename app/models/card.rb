class Card < ApplicationRecord
  belongs_to :user

  validates :name, presence: true, uniqueness: { scope: :user_id }
  validates :due_day, presence: true, numericality: { only_integer: true, in: 1..31 }

  scope :search_by_name, ->(term) { where("name ILIKE ?", "%#{term}%") if term.present? }
end
