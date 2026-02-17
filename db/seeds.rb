# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "Limpando banco de dados..."

Expense.destroy_all
Card.destroy_all
CategoryBudget.destroy_all
Income.destroy_all
Category.destroy_all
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
  { name: "Salário 1", value: 4000.00, received_date: Date.new(2026, 2, 5) },
  { name: "Salário 2", value: 2000.00, received_date: Date.new(2026, 2, 20) }
]

puts "Criando receitas..."

incomes_data.each do |data|
  user.incomes.create!(name: data[:name], value: data[:value], received_date: data[:received_date])
  puts "  - #{data[:name]}: R$ #{data[:value]}"
end

# Cartões de crédito
cards_data = [
  { name: "Nubank", due_day: 7 },
  { name: "C6 Bank", due_day: 10 },
  { name: "Will", due_day: 15 }
]

puts "Criando cartões de crédito..."

cards_data.each do |data|
  user.cards.create!(name: data[:name], due_day: data[:due_day])
  puts "  - #{data[:name]} (vencimento dia #{data[:due_day]})"
end

puts "Seed concluído!"
