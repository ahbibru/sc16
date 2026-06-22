#!/bin/bash
# =========================================================
# Установка CS 1.6 сервера на Linux (Ubuntu/Debian)
# Всё в одном скрипте — запустил и забыл
# =========================================================

set -e

echo "========================================="
echo "🚀 Установка CS 1.6 сервера"
echo "========================================="

# 1. Обновление и установка зависимостей
echo "📦 Установка зависимостей..."
apt update
apt install -y wget curl screen unzip

# 2. Удаляем старый сервер (если есть)
echo "🧹 Очистка старых файлов..."
rm -rf /opt/hlds/cs16

# 3. Скачиваем готовую рабочую сборку BasePack
echo "📥 Скачивание сервера..."
mkdir -p /opt/hlds
cd /opt/hlds
wget -q https://github.com/AMXX-pl/BasePack/releases/latest/download/base_pack.zip

# 4. Распаковка
echo "📂 Распаковка..."
unzip -q base_pack.zip -d cs16

# 5. Даём права на выполнение
chmod +x /opt/hlds/cs16/hlds_linux

# 6. Настраиваем Reunion (чтобы пускал пиратов)
echo "⚙️ Настройка Reunion..."
cat > /opt/hlds/cs16/cstrike/reunion.cfg << 'EOF'
Reunion = {
    ClientCommand = 1
    IsBeta = 0
    AuthVersion = 2
    SteamIdHashSalt = aB3dE5fG7hI9jK1lM2nO4pQ6rS8tU0vW
}
EOF

# 7. Создаём скрипт запуска
cat > /opt/hlds/cs16/start.sh << 'EOF'
#!/bin/bash
cd /opt/hlds/cs16
screen -S cs16 -dm ./hlds_run -game cstrike +map de_dust2 +maxplayers 6 -nomaster -insecure +port 27015
echo "✅ Сервер запущен!"
echo "🌐 Подключение: connect $(curl -s ifconfig.me):27015"
EOF
chmod +x /opt/hlds/cs16/start.sh

# 8. Запускаем сервер
echo "▶️ Запуск сервера..."
/opt/hlds/cs16/start.sh

# 9. Показываем статус
sleep 2
echo ""
echo "========================================="
echo "✅ Установка завершена!"
echo "========================================="
echo "🌐 IP сервера: $(curl -s ifconfig.me):27015"
echo ""
echo "📋 Команды:"
echo "  screen -r cs16    - войти в консоль сервера"
echo "  Ctrl+A, D         - выйти из консоли (сервер останется)"
echo "  /opt/hlds/cs16/start.sh - перезапустить сервер"
echo "========================================="
