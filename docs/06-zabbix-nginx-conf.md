# 6) Configuração do banco e NGINX para Zabbix

## Banco (usuário e DB)
```bash
sudo -iu postgres createuser --pwprompt zabbix
sudo -iu postgres createdb -O zabbix zabbix
zcat /usr/share/zabbix-sql-scripts/postgresql/server.sql.gz | sudo -u zabbix psql -U zabbix -d zabbix
```

## Config do servidor Zabbix
Edite `/etc/zabbix/zabbix_server.conf` e ajuste:
```
DBName=zabbix
DBUser=zabbix
DBPassword=SUA_SENHA_ZABBIX
```

## Timezone do PHP para Zabbix
Edite `/etc/zabbix/php-fpm.conf` e inclua:
```
php_value[date.timezone] = America/Sao_Paulo
```

## nginx (site do Zabbix)
Use o exemplo `config/zabbix_nginx.conf` (com porta 8181):
```bash
sudo cp config/zabbix_nginx.conf /etc/nginx/conf.d/zabbix.conf
sudo nginx -t && sudo systemctl enable zabbix-server zabbix-agent && sudo systemctl restart zabbix-server zabbix-agent nginx php8.2-fpm
```

## Otimização php.ini
Abra `/etc/php/8.2/fpm/php.ini` e ajuste, por exemplo:
```
max_execution_time = 600
```
