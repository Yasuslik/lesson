#!/bin/bash

echo "🐳 Демонстрація Docker образу"
echo ""

# Кроки з кольорами
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Крок 1: Побудова
echo -e "${BLUE}📦 Крок 1: Побудова образу...${NC}"
docker build -t my-first-image .
echo -e "${GREEN}✅ Образ побудовано!${NC}"
echo ""

# Показати розмір
echo "Розмір образу:"
docker images my-first-image
echo ""

# Крок 2: Запуск
echo -e "${BLUE}🚀 Крок 2: Запуск контейнера...${NC}"
docker run -d --name demo-app my-first-image
echo -e "${GREEN}✅ Контейнер запущено!${NC}"
echo ""

# Крок 3: Перегляд логів
echo -e "${BLUE}📋 Крок 3: Вивід контейнера:${NC}"
sleep 2
docker logs demo-app
echo ""

# Інформація
echo -e "${BLUE}ℹ️  Інформація:${NC}"
echo "  Переглянути логи:        docker logs demo-app"
echo "  Зайти в контейнер:       docker exec -it demo-app sh"
echo "  Зупинити контейнер:      docker stop demo-app"
echo "  Видалити контейнер:      docker rm demo-app"
echo "  Видалити образ:          docker rmi my-first-image"
echo ""
echo "🧹 Для очищення виконайте:"
echo "  docker stop demo-app && docker rm demo-app && docker rmi my-first-image"

