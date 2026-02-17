class Expense < ApplicationRecord
  belongs_to :user
  belongs_to :category

  enum :status, { paid: 0, scheduled: 1, pending: 2 }
  enum :recurring_interval, { days: 0, weeks: 1, months: 2, years: 3 }

  validates :name, presence: true
  validates :value, presence: true, numericality: { greater_than: 0 }
  validates :purchase_date, presence: true
  validates :recurring_count, presence: true, numericality: { greater_than: 0 }, if: :recurring?
  validates :recurring_interval, presence: true, if: :recurring?

  scope :search_by_name, ->(term) { where("name ILIKE ?", "%#{term}%") if term.present? }
  scope :by_month, ->(year, month) {
    start_date = Date.new(year, month, 1)
    end_date = start_date.end_of_month
    where(purchase_date: start_date..end_date)
  }

  after_create :create_recurring_expenses, if: :recurring?

  private

  def create_recurring_expenses
    recurring_count.times do |i|
      next_date = case recurring_interval
      when "days" then purchase_date + (i + 1).days
      when "weeks" then purchase_date + (i + 1).weeks
      when "months" then purchase_date + (i + 1).months
      when "years" then purchase_date + (i + 1).years
      end

      user.expenses.create!(
        name: name,
        value: value,
        category: category,
        purchase_date: next_date,
        status: status,
        recurring: false
      )
    end
  end
end
