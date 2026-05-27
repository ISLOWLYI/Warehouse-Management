# Warehouse Management

## Запуск

```bash
docker compose up --build
```

Приложение: http://localhost:3000
Просмотр отправленных писем (в разработке): http://localhost:3000/letter_opener

## Миграции и демо-данные

```bash
docker compose exec web bundle exec rails db:migrate
docker compose exec web bundle exec rails db:seed
```

## Данные для входа

| Email | Пароль |
|-------|--------|
| admin@warehouse.ru | password123 |

http://localhost:3000/users/sign_in

Регистрация новых пользователей — только по приглашению администратора через раздел "Участники" склада.

## Команды

Консоль:

```bash
docker compose exec web bin/rails console
```

Миграции:

```bash
docker compose exec web bin/rails db:migrate
```

Тесты:

```bash
docker compose exec -e RAILS_ENV=test web bundle exec rails test
```

Сброс БД (полная пересборка):

```bash
docker compose down -v && docker compose up --build
```

Сброс БД (без пересборки):

```bash
docker compose exec web bin/rails db:drop db:create db:migrate db:seed
```

## GitHub Codespaces

В `config/environments/development.rb` добавить для работы через туннель:

```ruby
# Разрешаем домены GitHub Codespaces
config.hosts << ".app.github.dev"
config.hosts << "localhost"

# Отключаем проверку Origin заголовка для CSRF
config.action_controller.forgery_protection_origin_check = false

# Доверяем всем прокси
require 'ipaddr'
config.action_dispatch.trusted_proxies = [IPAddr.new("0.0.0.0/0")]
```
