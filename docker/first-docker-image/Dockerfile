# Базовий образ - легка версія Linux
FROM ubuntu:3

# LABEL - додає мітки (метадані) до образу
LABEL author="Student"
LABEL description="Docker образ для ping 8.8.8.8"

# ENV - встановлює змінні середовища
ENV PING_TARGET="8.8.8.8"

# RUN - встановлюємо iputils для команди ping
RUN apk add --no-cache iputils

# CMD - команда яка виконається при запуску контейнера
# Виконуємо ping адреси 8.8.8.8
CMD ["ping", "8.8.8.8"]
