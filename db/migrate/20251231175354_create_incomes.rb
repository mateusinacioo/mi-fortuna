class CreateIncomes < ActiveRecord::Migration[8.0]
  def change
    create_table :incomes do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.decimal :value, precision: 10, scale: 2,  null: false

      t.timestamps
    end
  end
end
