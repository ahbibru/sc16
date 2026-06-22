#!/bin/bash
apt update && apt install -y wget curl screen unzip
rm -rf /opt/cs16
mkdir -p /opt && cd /opt
wget -qO- https://github.com/AMXX-pl/BasePack/releases/latest/download/base_pack.zip | unzip - && mv base_pack cs16
chmod +x /opt/cs16/hlds_linux
echo 'Reunion = { ClientCommand = 1 IsBeta = 0 AuthVersion = 2 SteamIdHashSalt = aB3dE5fG7hI9jK1lM2nO4pQ6rS8tU0vW }' > /opt/cs16/cstrike/reunion.cfg
echo 'linux addons/reunion/reunion_mm_i386.so' > /opt/cs16/cstrike/addons/metamod/plugins.ini
screen -S cs16 -dm /opt/cs16/hlds_run -game cstrike +map de_dust2 +maxplayers 6 -nomaster -insecure +port 27015
echo "✅ Сервер запущен! IP: $(curl -s ifconfig.me):27015"
