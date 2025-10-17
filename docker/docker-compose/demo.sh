#!/bin/bash

echo "🐳 Docker Compose - Демонстрація"
echo ""

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${BLUE}📦 Запуск всіх сервісів...${NC}"
docker-compose up -d

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Всі сервіси запущено!${NC}"
else
    echo "❌ Помилка при запуску"
    exit 1
fi

echo ""
echo -e "${BLUE}⏳ Чекаємо запуску сервісів...${NC}"
sleep 3

echo ""
echo -e "${GREEN}🎉 Готово! Відкрийте у браузері:${NC}"
echo ""
echo "  🌐 Web:  http://localhost:8080"
echo "  🔌 API:  http://localhost:8081"
echo ""

echo -e "${BLUE}📊 Статус контейнерів:${NC}"
docker-compose ps

echo ""
echo -e "${YELLOW}ℹ️  Корисні команди:${NC}"
echo "  docker-compose ps           - Переглянути статус"
echo "  docker-compose logs -f      - Переглянути логи"
echo "  docker-compose stop         - Зупинити сервіси"
echo "  docker-compose down         - Зупинити та видалити"
echo "  docker-compose down -v      - Видалити разом з volumes"
echo ""

