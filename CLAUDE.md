# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Comandos de Desenvolvimento

### Com Docker (recomendado)
```bash
docker compose up --build              # Inicia containers
docker compose exec puma bin/rails console  # Console Rails
docker compose exec puma bin/rails db:migrate  # Migrations
docker compose exec puma bin/rails db:seed     # Seed (limpa banco!)
docker compose exec puma bin/rails test        # Testes
docker compose exec puma bin/rails test test/models/user_test.rb  # Teste específico
```

### Sem Docker
```bash
bin/rails server      # Servidor
bin/rails console     # Console
bin/rails test        # Testes
bin/rails test test/models/user_test.rb -n test_method_name  # Teste específico
```

### Linting e Segurança
```bash
bin/rubocop           # Lint Ruby
bin/brakeman          # Análise de segurança
```

## Arquitetura

### Stack
- **Rails 8.0** com PostgreSQL 17
- **Frontend:** Tailwind CSS + Hotwired (Stimulus + Turbo) + ImportMap
- **Auth:** Devise
- **i18n:** pt-BR (padrão), rotas traduzidas via route_translator

### Models e Relacionamentos
```
User
├── has_many :categories (dependent: destroy)
├── has_many :incomes (dependent: destroy)
└── has_one_attached :avatar

Category
├── belongs_to :user
├── has_many :category_budgets (dependent: destroy)
└── enum status: { active: 0, inactive: 1 }

CategoryBudget
└── belongs_to :category
    (unique: category_id + year + month)

Income
└── belongs_to :user
```

### Estrutura de Controllers
- Todos os recursos são scoped para `current_user`
- Controllers retornam JSON para submissões via modal (AJAX)
- Padrão de resposta: `{ success: true/false, errors: [] }`
- HTTP 422 para erros de validação

### Stimulus Controllers (app/javascript/controllers/)
- `category_modal_controller.js` - Modal CRUD de categorias
- `income_modal_controller.js` - Modal CRUD de receitas
- `budget_selector_controller.js` - Seletor de mês/ano
- `currency_input_controller.js` - Máscara de moeda em inputs
- `status_filter_controller.js` - Filtro por status

### Utilitários JS (app/javascript/utils/)
- `currency.js` - Formatação BRL: `formatBRL()`, `parseBRL()`, `maskCurrency()`

## Padrões do Projeto

### Formatação de Moeda
- **Backend:** `format_brl(value)` helper (CurrencyHelper)
- **Frontend:** `formatBRL()` e `parseBRL()` de `utils/currency`
- **Input:** `data-controller="currency-input"` para máscara automática
- **Parsing no controller:** `value.to_s.gsub(".", "").gsub(",", ".").to_d`

### Rotas Traduzidas (pt-BR)
```ruby
resources :categories  # /categorias
resources :incomes     # /receitas
resources :budgets     # /orcamento
```

### Padrão de Modal
- Modais são controlados por Stimulus controllers
- Dados passados via `data-*-param` attributes
- Submit via fetch com JSON response
- Reload da página no sucesso

### Layout
- Header fixo (64px) + Sidebar + Conteúdo
- Footer fixo no bottom com `fixed bottom-0`
- Cor primária: green-500 (Tailwind)

## Convenções

- Locale padrão: `pt-BR`
- Todos os models têm scope `search_by_name` para busca
- Categorias têm filtro por status (active/inactive)
- Validações monetárias: `numericality: { greater_than: 0 }`
- Devise customizado em `Users::RegistrationsController` e `Users::PasswordsController`
