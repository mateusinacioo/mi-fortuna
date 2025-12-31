class Income < ApplicationRecord
  belongs_to :user

  validates :name, presence: true
  validates :value, presence: true, numericality: { greater_than: 0 }

  scope :search_by_name, ->(term) { where("name ILIKE ?", "%#{term}%") if term.present? }
end
