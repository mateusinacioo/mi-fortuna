class AddFieldsToCards < ActiveRecord::Migration[8.0]
  def up
    add_column :cards, :closing_day, :integer
    add_column :cards, :credit_limit, :decimal, precision: 10, scale: 2
    add_column :cards, :brand, :string
    add_reference :cards, :account, foreign_key: true

    # Set defaults for existing records (if any)
    Card.reset_column_information
    if Card.any?
      Card.select(:user_id).distinct.each do |card|
        account = Account.find_or_create_by!(user_id: card.user_id, name: "Conta Padrão") do |a|
          a.account_type = "Carteira"
        end
        Card.where(user_id: card.user_id, account_id: nil).update_all(account_id: account.id, closing_day: 1)
      end
    end

    change_column_null :cards, :closing_day, false
    change_column_null :cards, :account_id, false
  end

  def down
    remove_reference :cards, :account
    remove_column :cards, :brand
    remove_column :cards, :credit_limit
    remove_column :cards, :closing_day
  end
end
