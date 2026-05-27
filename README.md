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

При запуске в GitHub Codespaces всё настраивается автоматически — хост, порты, LetterOpener.

Письма (приглашения) доступны по адресу: `/letter_opener` от корня приложения (например `https://xxx-3000.githubpreview.dev/letter_opener`).
