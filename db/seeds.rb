# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "Limpando banco de dados..."

Expense.destroy_all
Card.destroy_all
CategoryBudget.destroy_all
Income.destroy_all
Category.destroy_all
Account.destroy_all
User.destroy_all

puts "Banco limpo!"

puts "Criando usuário de desenvolvimento..."

user = User.create!(
  email: "dev@example.com",
  password: "123456",
  password_confirmation: "123456",
  name: "Desenvolvedor"
)

puts "Usuário criado: #{user.email}"

# Contas
accounts_data = [
  { name: "Mercado Pago", account_type: "Carteira", icon: "mercado-pago" }
]

puts "Criando contas..."

accounts_data.each do |data|
  user.accounts.create!(name: data[:name], account_type: data[:account_type], icon: data[:icon])
  puts "  - #{data[:name]} (#{data[:account_type]}, icon: #{data[:icon]})"
end

mercado_pago = user.accounts.find_by!(name: "Mercado Pago")

# Categorias com orçamentos mensais
categories_data = [
  { name: "Rancho", budget: 1250.00 },
  { name: "Gasolina", budget: 450.00 },
  { name: "Academia", budget: 0.00 },
  { name: "Farmácia/Saúde/Dentista", budget: 100.00 },
  { name: "Roupas/Joias/Perfume/Sapato", budget: 800.00 },
  { name: "Carro Manutenção", budget: 300.00 },
  { name: "Estudos", budget: 289.01 },
  { name: "Salão Beleza e Barbearia", budget: 200.00 },
  { name: "Mercado/Padaria", budget: 360.00 },
  { name: "Lazer", budget: 400.00 },
  { name: "Para a Casa", budget: 100.00 },
  { name: "Presentes", budget: 450.00 },
  { name: "Outros", budget: 1200.00 }
]

puts "Criando categorias e orçamentos..."

categories_data.each do |data|
  category = user.categories.create!(name: data[:name], status: :active)

  # Criar orçamentos para Janeiro, Fevereiro e Março de 2026
  [ 1, 2, 3 ].each do |month|
    CategoryBudget.create!(
      category: category,
      year: 2026,
      month: month,
      value: data[:budget]
    )
  end

  puts "  - #{category.name}: R$ #{data[:budget]}"
end

# Receitas
incomes_data = [
  { name: "Salário 1", value: 4000.00, received_date: Date.new(2026, 2, 5), account: mercado_pago },
  { name: "Salário 2", value: 2000.00, received_date: Date.new(2026, 2, 20), account: mercado_pago }
]

puts "Criando receitas..."

incomes_data.each do |data|
  user.incomes.create!(name: data[:name], value: data[:value], received_date: data[:received_date], account: data[:account])
  puts "  - #{data[:name]}: R$ #{data[:value]} (#{data[:account].name})"
end

# Cartões de crédito
cards_data = [
  { name: "Nubank", due_day: 7, closing_day: 1, brand: "mastercard", credit_limit: 5000.00, account: mercado_pago },
  { name: "C6 Bank", due_day: 10, closing_day: 3, brand: "visa", credit_limit: 3000.00, account: mercado_pago },
  { name: "Will", due_day: 15, closing_day: 8, brand: "visa", credit_limit: 2000.00, account: mercado_pago }
]

puts "Criando cartões de crédito..."

cards_data.each do |data|
  user.cards.create!(
    name: data[:name],
    due_day: data[:due_day],
    closing_day: data[:closing_day],
    brand: data[:brand],
    credit_limit: data[:credit_limit],
    account: data[:account]
  )
  puts "  - #{data[:name]} (#{data[:brand]}, vencimento dia #{data[:due_day]}, fechamento dia #{data[:closing_day]})"
end

puts "Seed concluído!"
