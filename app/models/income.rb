class Income < ApplicationRecord
  belongs_to :user

  enum :recurring_interval, { days: 0, weeks: 1, months: 2, years: 3 }

  validates :name, presence: true
  validates :value, presence: true, numericality: { greater_than: 0 }
  validates :received_date, presence: true
  validates :recurring_count, presence: true, numericality: { greater_than: 0 }, if: :recurring?
  validates :recurring_interval, presence: true, if: :recurring?

  scope :search_by_name, ->(term) { where("name ILIKE ?", "%#{term}%") if term.present? }
  scope :by_month, ->(year, month) {
    start_date = Date.new(year, month, 1)
    end_date = start_date.end_of_month
    where(received_date: start_date..end_date)
  }

  after_create :create_recurring_incomes, if: :recurring?

  private

  def create_recurring_incomes
    recurring_count.times do |i|
      next_date = case recurring_interval
      when "days" then received_date + (i + 1).days
      when "weeks" then received_date + (i + 1).weeks
      when "months" then received_date + (i + 1).months
      when "years" then received_date + (i + 1).years
      end

      user.incomes.create!(
        name: name,
        value: value,
        received_date: next_date,
        recurring: false
      )
    end
  end
end
