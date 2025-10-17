# Основи Dockerfile

Простий приклад для демонстрації основних команд Dockerfile.

## 📁 Файли проєкту

```
first-docker-image/
├── Dockerfile      # Інструкції для побудови образу
├── script.sh       # Скрипт який запускається в контейнері
├── welcome.txt     # Текстовий файл для демонстрації COPY
├── info.txt        # Ще один текстовий файл
└── demo.sh         # Скрипт для демонстрації
```

## 🔧 Команди Dockerfile (у цьому прикладі)

| Команда | Опис | Приклад |
|---------|------|---------|
| `FROM` | Базовий образ | `FROM alpine:latest` |
| `LABEL` | Мітки (метадані) | `LABEL author="Student"` |
| `ENV` | Змінні середовища | `ENV APP_NAME="MyApp"` |
| `WORKDIR` | Робоча директорія | `WORKDIR /app` |
| `RUN` | Виконати команду при збірці | `RUN apk add bash` |
| `COPY` | Копіювати файли в образ | `COPY script.sh /app/` |
| `EXPOSE` | Документація порту | `EXPOSE 8080` |
| `CMD` | Команда при запуску | `CMD ["./script.sh"]` |

## 🚀 Швидкий запуск

```bash
# Запустити демонстрацію
./demo.sh
```

## 📝 Команди покроково

### 1. Побудувати образ
```bash
docker build -t my-first-image .
```
- `-t my-first-image` - назва образу
- `.` - контекст (поточна директорія)

### 2. Запустити контейнер
```bash
docker run -d --name demo-app my-first-image
```
- `-d` - запустити у фоновому режимі
- `--name demo-app` - назва контейнера

### 3. Переглянути логи
```bash
docker logs demo-app
```

### 4. Зайти в контейнер
```bash
docker exec -it demo-app sh
```
- `-it` - інтерактивний режим
- `sh` - запустити shell

Всередині контейнера можна:
```bash
ls -la          # Переглянути файли
cat welcome.txt # Прочитати файл
env             # Переглянути змінні середовища
exit            # Вийти
```

### 5. Зупинити і видалити
```bash
docker stop demo-app
docker rm demo-app
docker rmi my-first-image
```

## 💡 Що відбувається?

1. **FROM alpine:latest** - завантажується легкий Linux образ (5 МБ)
2. **LABEL** - додаються мітки для документації
3. **ENV** - встановлюються змінні `APP_NAME` та `APP_VERSION`
4. **WORKDIR /app** - створюється та встановлюється робоча директорія
5. **RUN apk add** - встановлюються bash та curl
6. **COPY** - файли з вашого комп'ютера копіюються в образ
7. **CMD** - при запуску контейнера виконується `script.sh`

## 🎯 Для демонстрації на уроці

Покажіть:
1. Вміст Dockerfile з поясненнями кожної команди
2. Запустіть `./demo.sh` - покаже весь процес
3. Виконайте `docker exec -it demo-app sh` - зайдіть в контейнер
4. Всередині покажіть, що файли скопійовані: `ls -la`, `cat welcome.txt`
5. Перевірте змінні: `echo $APP_NAME`
6. Покажіть різницю в розмірі образів: `docker images`

## 🧹 Очищення

```bash
docker stop demo-app
docker rm demo-app
docker rmi my-first-image
```

Або одним рядком:
```bash
docker stop demo-app && docker rm demo-app && docker rmi my-first-image
```
