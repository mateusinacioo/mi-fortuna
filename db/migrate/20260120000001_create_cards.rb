class CreateCards < ActiveRecord::Migration[8.0]
  def change
    create_table :cards do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.integer :due_day, null: false

      t.timestamps
    end

    add_index :cards, [ :user_id, :name ], unique: true
  end
end
