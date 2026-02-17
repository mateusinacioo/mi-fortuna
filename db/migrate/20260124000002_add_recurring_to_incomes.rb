class AddRecurringToIncomes < ActiveRecord::Migration[8.0]
  def change
    add_column :incomes, :recurring, :boolean, default: false, null: false
    add_column :incomes, :recurring_count, :integer
    add_column :incomes, :recurring_interval, :integer
  end
end
