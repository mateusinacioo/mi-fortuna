class CreateExpenses < ActiveRecord::Migration[8.0]
  def change
    create_table :expenses do |t|
      t.references :user, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true
      t.string :name, null: false
      t.decimal :value, precision: 10, scale: 2, null: false
      t.date :purchase_date, null: false
      t.integer :status, default: 0, null: false
      t.boolean :recurring, default: false, null: false
      t.integer :recurring_count
      t.integer :recurring_interval

      t.timestamps
    end

    add_index :expenses, [ :user_id, :purchase_date ]
  end
end
