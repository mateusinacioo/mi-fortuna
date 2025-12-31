class CategoryBudget < ApplicationRecord
  belongs_to :category

  validates :year, presence: true
  validates :month, presence: true, inclusion: { in: 1..12 }
  validates :value, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :category_id, uniqueness: { scope: [ :year, :month ] }
end
