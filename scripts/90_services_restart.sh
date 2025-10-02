#!/usr/bin/env bash
set -euo pipefail
sudo systemctl restart nginx php8.2-fpm postgresql zabbix-server zabbix-agent grafana-server || true
sudo systemctl status nginx --no-pager || true
sudo systemctl status grafana-server --no-pager || true
