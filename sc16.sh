#!/bin/bash
# Универсальный установщик CS 1.6 сервера + Reunion

set -e

echo "========================================="
echo "🚀 Установка CS 1.6 сервера + Reunion"
echo "========================================="

# 1. Обновляем систему и ставим зависимости
echo "📦 Установка зависимостей..."
apt update
apt install -y wget curl screen unzip

# 2. Создаём папку для сервера
echo "📁 Создание папки для сервера..."
mkdir -p /opt/hlds/cs16

# 3. Скачиваем сервер через SteamCMD
echo "📥 Скачивание сервера CS 1.6..."
mkdir -p ~/steamcmd
cd ~/steamcmd
curl -sqL "https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz" | tar zxvf -
./steamcmd.sh +login anonymous +force_install_dir /opt/hlds/cs16 +app_update 90 validate +quit

# 4. Устанавливаем Metamod
echo "🔧 Установка Metamod..."
cd /opt/hlds/cs16/cstrike
mkdir -p addons/metamod/dlls
cd addons/metamod/dlls
wget -q https://github.com/Balimbanana/metamod-p/raw/master/release/metamod-p-1.21p37-linux-i686.tar.gz -O metamod.tar.gz
tar -xzf metamod.tar.gz
cd /opt/hlds/cs16/cstrike
sed -i 's/gamedll_linux "dlls\/cs_i386.so"/gamedll_linux "addons\/metamod\/dlls\/metamod_i386.so"/' liblist.gam

# 5. Устанавливаем Reunion
echo "🔗 Установка Reunion (обход Steam проверки)..."
cd /opt/hlds/cs16/cstrike
mkdir -p addons/reunion
wget -q https://github.com/s1lentq/Reunion/releases/download/0.1.108/Reunion_0.1.108.zip -O reunion.zip
unzip -q reunion.zip -d reunion_temp
cp reunion_temp/bin/linux64/reunion_mm_i386.so addons/reunion/
cp reunion_temp/reunion.cfg .
rm -rf reunion_temp reunion.zip

# 6. Настраиваем Reunion
echo "⚙️ Настройка Reunion..."
cat > reunion.cfg << 'EOF'
Reunion = {
    ClientCommand = 1
    IsBeta = 0
    AuthVersion = 2
    SteamIdHashSalt = qwertyuiopasdfghjklmnbvcxz123456789
}
EOF

# 7. Подключаем Reunion к Metamod
echo "🔌 Подключение Reunion к Metamod..."
echo 'linux addons/reunion/reunion_mm_i386.so' > /opt/hlds/cs16/cstrike/addons/metamod/plugins.ini

# 8. Создаём скрипт запуска
echo "📝 Создание скрипта запуска..."
cat > /opt/hlds/cs16/start.sh << 'EOF'
#!/bin/bash
cd /opt/hlds/cs16
screen -S cs16 -dm ./hlds_run -game cstrike +map de_dust2 +maxplayers 6 -nomaster -insecure +port 27015
echo "✅ Сервер запущен в screen сессии 'cs16'"
echo "🌐 Подключение: connect $(curl -s ifconfig.me):27015"
EOF
chmod +x /opt/hlds/cs16/start.sh

# 9. Запускаем сервер
echo "▶️ Запуск сервера..."
/opt/hlds/cs16/start.sh

echo "========================================="
echo "✅ Установка завершена!"
echo "========================================="
echo "📋 Команды управления:"
echo "  screen -r cs16    - войти в консоль сервера"
echo "  Ctrl+A, D         - выйти из консоли (сервер останется работать)"
echo "  /opt/hlds/cs16/start.sh - запустить сервер"
echo ""
echo "🌐 IP адрес сервера: $(curl -s ifconfig.me):27015"
echo ""
echo "🎮 Подключение в CS 1.6: connect $(curl -s ifconfig.me):27015"
