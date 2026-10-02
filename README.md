# secure-api-lab

REST API для лабораторної роботи.

## Встановлення та запуск

1. Встановіть залежності:
```bash
npm install
```
2. Запустіть сервер:
```bash
npm start
```

## Тестування

Для запуску тестового клієнта використовуйте:
```bash
npm test
```

## API Ендпоінти

| HTTP Метод | URL | Опис | Заголовки | Тіло запиту | Статуси |
| --- | --- | --- | --- | --- | --- |
| GET | /documents | Отримати всі документи | X-Login, X-Password | - | 200, 401 |
| POST | /documents | Створити документ | X-Login, X-Password | { "title": "...", "content": "..." } | 201, 400, 401 |
| DELETE | /documents/:id | Видалити документ | X-Login, X-Password | - | 204, 401, 404 |
| GET | /employees | Отримати співробітників (admin) | X-Login, X-Password | - | 200, 401, 403 |
