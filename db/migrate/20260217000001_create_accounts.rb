class CreateAccounts < ActiveRecord::Migration[8.0]
  def change
    create_table :accounts do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.string :account_type, null: false, default: "Carteira"

      t.timestamps
    end

    add_index :accounts, [ :user_id, :name ], unique: true
  end
end
