#!/usr/bin/env bash
set -euo pipefail

if ! command -v grafana-cli >/dev/null 2>&1; then
  echo "grafana-cli não encontrado. Adicione ao PATH: export PATH="/usr/share/grafana/bin:$PATH""
  exit 1
fi

sudo grafana-cli plugins install alexanderzobnin-zabbix-app
sudo grafana-cli plugins update-all

sudo systemctl daemon-reload
sudo systemctl enable grafana-server
sudo systemctl restart grafana-server

echo "[OK] Plugin Zabbix instalado."
