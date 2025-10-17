# Docker Compose - Основи

Простий приклад для демонстрації роботи з Docker Compose.

## 🎯 Що таке Docker Compose?

Docker Compose дозволяє запускати **кілька контейнерів одночасно** за допомогою одного конфігураційного файлу.

## 📁 Структура проєкту

```
docker-compose/
├── docker-compose.yml   # Конфігурація всіх сервісів
├── web/
│   └── index.html      # Веб-сторінка
├── api/
│   └── index.html      # API сторінка
├── demo.sh             # Скрипт для запуску
└── README.md
```

## 🏗️ Сервіси в цьому прикладі

### 1. 🌐 Web (nginx)
- **Образ:** `nginx:alpine`
- **Порт:** 8080
- **Призначення:** Веб-сервер з HTML сторінкою

### 2. 🔌 API (httpd)
- **Образ:** `httpd:alpine`
- **Порт:** 8081
- **Призначення:** API сервіс (Apache)

### 3. 🗄️ Database (PostgreSQL)
- **Образ:** `postgres:alpine`
- **Порт:** 5432 (внутрішній)
- **Призначення:** База даних
- **Дані:** Зберігаються у volume `db-data`

## 🚀 Швидкий запуск

```bash
# Запустити демонстрацію
./demo.sh
```

Або вручну:
```bash
docker-compose up -d
```

Відкрийте у браузері:
- Web: http://localhost:8080
- API: http://localhost:8081

## 📝 Основні команди Docker Compose

### Запуск та зупинка

```bash
# Запустити всі сервіси
docker-compose up

# Запустити у фоновому режимі
docker-compose up -d

# Зупинити сервіси (контейнери залишаються)
docker-compose stop

# Запустити зупинені сервіси
docker-compose start

# Зупинити та видалити контейнери
docker-compose down

# Видалити разом з volumes
docker-compose down -v
```

### Перегляд інформації

```bash
# Статус сервісів
docker-compose ps

# Логи всіх сервісів
docker-compose logs

# Логи конкретного сервісу
docker-compose logs web

# Слідкувати за логами в реальному часі
docker-compose logs -f
```

### Управління сервісами

```bash
# Перезапустити сервіс
docker-compose restart web

# Зупинити конкретний сервіс
docker-compose stop web

# Видалити та пересобрати образи
docker-compose up -d --build

# Масштабування (запустити кілька екземплярів)
docker-compose up -d --scale web=3
```

## 🔧 Структура docker-compose.yml

```yaml
version: '3.8'           # Версія формату

services:                # Секція з сервісами
  web:                   # Назва сервісу
    image: nginx:alpine  # Образ для використання
    ports:               # Прокидання портів
      - "8080:80"        # хост:контейнер
    volumes:             # Монтування директорій
      - ./web:/usr/share/nginx/html
    networks:            # Підключення до мережі
      - app-network
    depends_on:          # Залежності
      - api

volumes:                 # Named volumes
  db-data:

networks:                # Мережі
  app-network:
```

## 💡 Ключові концепції

### 1. Services (Сервіси)
Кожен сервіс = один контейнер. Можна запустити кілька екземплярів одного сервісу.

### 2. Networks (Мережі)
Контейнери в одній мережі можуть спілкуватися між собою за іменами сервісів.

Приклад: контейнер `web` може звернутися до `api` просто як `http://api:80`

### 3. Volumes (Томи)
- **Bind mounts** (`./web:/usr/share/nginx/html`) - прив'язка локальної директорії
- **Named volumes** (`db-data:`) - Docker керує збереженням даних

### 4. depends_on (Залежності)
Контролює порядок запуску. `web` запуститься після `api`.

## 🎓 Для демонстрації на уроці

### Крок 1: Показати docker-compose.yml
Поясніть структуру файлу та 3 сервіси.

### Крок 2: Запустити
```bash
./demo.sh
```

### Крок 3: Відкрити браузер
Покажіть роботу веб-сервісів на портах 8080 та 8081.

### Крок 4: Переглянути статус
```bash
docker-compose ps
docker-compose logs
```

### Крок 5: Зайти в контейнер
```bash
docker-compose exec web sh
docker-compose exec db psql -U student -d myapp
```

### Крок 6: Зупинити
```bash
docker-compose down
```

## 🆚 Docker vs Docker Compose

| Аспект | Docker | Docker Compose |
|--------|--------|----------------|
| Кількість контейнерів | Один за раз | Багато одночасно |
| Конфігурація | Команди в терміналі | YAML файл |
| Мережі | Потрібно створювати вручну | Автоматично |
| Volumes | Потрібно створювати вручну | Автоматично |
| Складність | Прості завдання | Багатоконтейнерні застосунки |

## 🧹 Очищення

```bash
# Зупинити та видалити контейнери
docker-compose down

# Видалити разом з volumes (БД буде видалена!)
docker-compose down -v

# Видалити також образи
docker-compose down --rmi all
```

## 📚 Корисні ресурси

- [Офіційна документація Docker Compose](https://docs.docker.com/compose/)
- [Compose file reference](https://docs.docker.com/compose/compose-file/)

