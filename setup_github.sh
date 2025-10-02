#!/usr/bin/env bash
set -euo pipefail

echo "Configurando repositório Git para https://github.com/B4rbelli/nginx-zabbix-postgres-grafana.git"
git init
git add .
git commit -m "Inicial: NGINX + Zabbix + PostgreSQL + Grafana (Debian 12)"
git branch -M main
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/B4rbelli/nginx-zabbix-postgres-grafana.git"
echo ">>> Agora execute: git push -u origin main"
