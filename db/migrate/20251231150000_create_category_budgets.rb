class CreateCategoryBudgets < ActiveRecord::Migration[8.0]
  def change
    create_table :category_budgets do |t|
      t.references :category, null: false, foreign_key: true
      t.integer :year, null: false
      t.integer :month, null: false
      t.decimal :value, precision: 10, scale: 2, default: 0

      t.timestamps
    end

    add_index :category_budgets, [ :category_id, :year, :month ], unique: true
  end
end
