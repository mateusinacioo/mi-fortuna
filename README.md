# Mi Fortuna

Aplicação Ruby on Rails para gestão financeira.

## Requisitos

- Ruby 3.3.0
- PostgreSQL 17
- Bundler

## Setup

### Com Docker (Ambiente desenvolvimento)

1. Suba os containers:

```bash
docker compose up --build
```

2. Em outro terminal, crie o banco de dados:

```bash
docker compose exec puma bin/rails db:create db:migrate db:seed
```

3. Acesse http://localhost:3000

#### Comandos úteis

```bash
# Rodar em background
docker compose up -d

# Ver logs
docker compose logs -f puma

# Console Rails
docker compose exec puma bin/rails console

# Rodar migrations
docker compose exec puma bin/rails db:migrate

# Rodar testes
docker compose exec puma bin/rails test

# Parar containers
docker compose down

# Parar e remover volumes (limpa o banco)
docker compose down -v
```

### Sem Docker

1. Instale o Ruby 3.3.0 (recomendado usar [asdf](https://asdf-vm.com/) ou [rbenv](https://github.com/rbenv/rbenv)):

```bash
asdf install ruby 3.3.0
```

2. Instale o PostgreSQL 17:

```bash
# Ubuntu/Debian
sudo apt install postgresql-17

# macOS
brew install postgresql@17
```

3. Instale as dependências:

```bash
bundle install
```

4. Configure o banco de dados:

```bash
bin/rails db:create db:migrate db:seed
```

5. Inicie o servidor:

```bash
bin/rails server
```

6. Acesse http://localhost:3000
