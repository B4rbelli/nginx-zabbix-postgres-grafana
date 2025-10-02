#!/usr/bin/env bash
set -euo pipefail
cd /tmp
# Ajuste a versão conforme necessário
ZB_DEB="zabbix-release_6.0-5+debian12_all.deb"
wget -O "$ZB_DEB" "https://repo.zabbix.com/zabbix/6.0/debian/pool/main/z/zabbix-release/${ZB_DEB}"
sudo apt install -y "./$ZB_DEB"
sudo apt update && sudo apt -y upgrade && sudo apt update
sudo apt install -y zabbix-server-pgsql zabbix-frontend-php php-pgsql zabbix-nginx-conf zabbix-sql-scripts zabbix-agent
echo "[OK] Zabbix pacotes instalados."
