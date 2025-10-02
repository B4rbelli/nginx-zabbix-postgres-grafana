SHELL := /bin/bash

# === Comandos de atalho ===
# sudo make base
# sudo make sources
# sudo make webdb
# sudo make zabbix
# sudo make grafana
# sudo make all
# make status

.PHONY: base sources webdb zabbix grafana all status

base:
	./scripts/10_install_base.sh

sources:
	./scripts/20_sources_list.sh

webdb:
	./scripts/30_install_nginx_php_postgres.sh
	./scripts/40_config_php_nginx.sh

zabbix:
	./scripts/50_install_zabbix.sh
	./scripts/60_config_zabbix_nginx.sh

grafana:
	./scripts/70_install_grafana.sh
	./scripts/80_grafana_plugins.sh

all: base sources webdb zabbix grafana
	./scripts/90_services_restart.sh

status:
	./scripts/00_check_env.sh
