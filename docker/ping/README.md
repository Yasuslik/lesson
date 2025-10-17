# Урок: CMD та життєвий цикл контейнера

Цей урок демонструє, як команда `CMD` визначає "сенс життя" для контейнера.

## Три сценарії

### 1. Контейнер з кінцевою метою (Dockerfile.finite)
```bash
docker build -t ping-finite -f Dockerfile.finite .
docker run --name test-finite ping-finite
```

**Що відбувається:** Контейнер виконає 4 пінги і завершиться зі статусом 0 (успіх).

**Поведінка:** Контейнер виконав своє завдання і зупинився.

---

### 2. Контейнер з помилкою (Dockerfile.error)
```bash
docker build -t ping-error -f Dockerfile.error .
docker run --name test-error ping-error
```

**Що відбувається:** Контейнер спробує пропінгувати некоректну IP адресу `8.8.8.8.8` і завершиться з помилкою.

**Поведінка:** Контейнер не зміг виконати своє завдання і зупинився з кодом помилки.

---

### 3. Контейнер з безперервною роботою (Dockerfile.infinite)
```bash
docker build -t ping-infinite -f Dockerfile.infinite .
docker run --name test-infinite ping-infinite
```

**Що відбувається:** Контейнер буде безперервно пінгувати `8.8.8.8` доки його не зупинять вручну.

**Поведінка:** Контейнер працює нескінченно (як сервіс).

Щоб зупинити: `Ctrl+C` або в іншому терміналі:
```bash
docker stop test-infinite
```

---

## Перевірка статусів

Переглянути всі контейнери (включаючи зупинені):
```bash
docker ps -a
```

Переглянути логи контейнера:
```bash
docker logs test-finite
docker logs test-error
docker logs test-infinite
```

Переглянути код виходу:
```bash
docker inspect test-finite --format='{{.State.ExitCode}}'
docker inspect test-error --format='{{.State.ExitCode}}'
```

---

## Ключові висновки

1. **Кінцевий:** Контейнер виконав завдання і завершився успішно (Exit Code: 0)
2. **Помилка:** Контейнер не зміг виконати завдання і завершився з помилкою (Exit Code: ≠ 0)
3. **Безкінечний:** Контейнер працює безперервно, поки його не зупинять (як сервіси: веб-сервери, бази даних тощо)

---

## Очищення

```bash
docker rm test-finite test-error test-infinite
docker rmi ping-finite ping-error ping-infinite
```

