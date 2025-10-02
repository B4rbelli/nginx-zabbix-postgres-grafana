#!/usr/bin/env bash
set -euo pipefail

# Ajustes de php.ini (fragmento)
PHP_INI="/etc/php/8.2/fpm/php.ini"
if [ -f "$PHP_INI" ]; then
  sudo cp "$PHP_INI" "$PHP_INI.backup.$(date +%F_%H%M%S)"
  sudo awk '1' "$PHP_INI" > /tmp/php.ini.tmp
  # Apenas avisa; usuário pode aplicar manualmente o fragmento se preferir
  echo "[INFO] Consulte config/php.ini.fragment e aplique ajustes no $PHP_INI"
fi

# pg_hba.conf md5 auth
PG_HBA="/etc/postgresql/15/main/pg_hba.conf"
if [ -f "$PG_HBA" ]; then
  sudo cp "$PG_HBA" "$PG_HBA.backup.$(date +%F_%H%M%S)"
  echo "[INFO] Consulte config/pg_hba.conf.fragment e ajuste $PG_HBA para md5 conforme necessário."
  sudo systemctl restart postgresql
fi

sudo systemctl restart nginx php8.2-fpm
echo "[OK] Configuração aplicada (verifique fragments em config/)."
