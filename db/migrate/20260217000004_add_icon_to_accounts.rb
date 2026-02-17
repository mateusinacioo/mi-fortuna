class AddIconToAccounts < ActiveRecord::Migration[8.0]
  def change
    add_column :accounts, :icon, :string
  end
end
