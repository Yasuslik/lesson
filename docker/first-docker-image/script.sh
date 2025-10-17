#!/bin/bash

echo "=================================="
echo "🐳 Контейнер запущено!"
echo "=================================="
echo ""

echo "📋 Інформація про середовище:"
echo "  APP_NAME: $APP_NAME"
echo "  APP_VERSION: $APP_VERSION"
echo ""

echo "📂 Робоча директорія: $(pwd)"
echo ""

echo "📄 Вміст welcome.txt:"
cat welcome.txt
echo ""

echo "📄 Вміст info.txt:"
cat info.txt
echo ""

echo "🖥️  Система:"
echo "  Hostname: $(hostname)"
echo "  OS: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)"
echo ""

echo "✅ Контейнер працює!"
echo "=================================="

# Тримаємо контейнер запущеним
tail -f /dev/null

