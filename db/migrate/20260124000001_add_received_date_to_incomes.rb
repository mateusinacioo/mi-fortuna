class AddReceivedDateToIncomes < ActiveRecord::Migration[8.0]
  def change
    add_column :incomes, :received_date, :date, null: false, default: -> { "CURRENT_DATE" }
    add_index :incomes, [ :user_id, :received_date ]
  end
end
