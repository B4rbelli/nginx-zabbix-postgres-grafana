#!/usr/bin/env bash
set -euo pipefail

sudo apt install -y gnupg2 apt-transport-https software-properties-common wget

sudo install -d -m 0755 /etc/apt/keyrings
wget -q -O - https://apt.grafana.com/gpg.key | sudo gpg --dearmor -o /etc/apt/keyrings/grafana.gpg

echo "deb [signed-by=/etc/apt/keyrings/grafana.gpg] https://apt.grafana.com stable main" |   sudo tee /etc/apt/sources.list.d/grafana.list >/dev/null

sudo apt update
sudo apt install -y grafana

# Ajustes em /etc/grafana/grafana.ini ficam a cargo do operador
sudo systemctl daemon-reload
sudo systemctl enable grafana-server
sudo systemctl start grafana-server

echo "[OK] Grafana instalado em http://IP_DO_SERVIDOR:3000 (admin/admin)."
