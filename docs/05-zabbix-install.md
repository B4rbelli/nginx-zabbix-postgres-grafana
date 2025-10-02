# 5) Download e instalação do Zabbix

> Exemplo com Zabbix 6.0 LTS para Debian 12 — ajuste se quiser outra versão.

```bash
cd /tmp
wget https://repo.zabbix.com/zabbix/6.0/debian/pool/main/z/zabbix-release/zabbix-release_6.0-5+debian12_all.deb
sudo apt install -y ./zabbix-release_6.0-5+debian12_all.deb
sudo apt update && sudo apt -y upgrade && sudo apt update

sudo apt install -y zabbix-server-pgsql zabbix-frontend-php php-pgsql zabbix-nginx-conf zabbix-sql-scripts zabbix-agent
```
