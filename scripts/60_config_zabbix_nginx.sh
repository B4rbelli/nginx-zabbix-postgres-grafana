#!/usr/bin/env bash
set -euo pipefail

read -rsp "Defina a senha do usuário do banco Zabbix (zabbix): " ZBPASS
echo

sudo -iu postgres createuser --pwprompt zabbix <<EOF
$ZBPASS
$ZBPASS
EOF
sudo -iu postgres createdb -O zabbix zabbix

# carga do schema
zcat /usr/share/zabbix-sql-scripts/postgresql/server.sql.gz | sudo -u zabbix psql -U zabbix -d zabbix

# zabbix_server.conf
ZBX_CONF="/etc/zabbix/zabbix_server.conf"
sudo cp "$ZBX_CONF" "$ZBX_CONF.backup.$(date +%F_%H%M%S)"
sudo sed -i "s/^#\?\s*DBName=.*/DBName=zabbix/" "$ZBX_CONF"
sudo sed -i "s/^#\?\s*DBUser=.*/DBUser=zabbix/" "$ZBX_CONF"
if grep -q '^#\?\s*DBPassword=' "$ZBX_CONF"; then
  sudo sed -i "s/^#\?\s*DBPassword=.*/DBPassword=$ZBPASS/" "$ZBX_CONF"
else
  echo "DBPassword=$ZBPASS" | sudo tee -a "$ZBX_CONF" >/dev/null
fi

# timezone do PHP para Zabbix
ZBX_PHP="/etc/zabbix/php-fpm.conf"
if [ -f "$ZBX_PHP" ]; then
  sudo cp "$ZBX_PHP" "$ZBX_PHP.backup.$(date +%F_%H%M%S)"
  if ! grep -q "date.timezone" "$ZBX_PHP"; then
    echo "php_value[date.timezone] = America/Sao_Paulo" | sudo tee -a "$ZBX_PHP" >/dev/null
  fi
fi

# nginx conf
sudo cp "$(dirname "$0")/../config/zabbix_nginx.conf" /etc/nginx/conf.d/zabbix.conf
sudo nginx -t

sudo systemctl enable zabbix-server zabbix-agent
sudo systemctl restart zabbix-server zabbix-agent nginx php8.2-fpm

echo "[OK] Zabbix configurado. Acesse via http://IP_DO_SERVIDOR:8181"
