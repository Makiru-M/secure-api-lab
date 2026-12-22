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

## Скріншоти Postman

### 200 OK — Успішний запит (GET /documents)
![200 OK](screenshots/200-success.jpg)

### 401 Unauthorized — Невірні облікові дані (GET /documents)
![401 Unauthorized](screenshots/401-unauthorized.jpg)

### 403 Forbidden — Недостатньо прав (GET /employees)
![403 Forbidden](screenshots/403-forbidden.jpg)

### 404 Not Found — Документ не знайдено (DELETE /documents/999999)
![404 Not Found](screenshots/404-not-found.jpg)
