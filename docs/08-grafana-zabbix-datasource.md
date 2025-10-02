# 8) Plugin e Data Sources no Grafana

## Plugin Zabbix
```bash
sudo grafana-cli plugins install alexanderzobnin-zabbix-app
sudo grafana-cli plugins update-all
sudo systemctl daemon-reload
sudo systemctl enable grafana-server
sudo systemctl restart grafana-server
```

Se `grafana-cli` não estiver no PATH, adicione ao `~/.bashrc`:
```
export PATH="/usr/share/grafana/bin:$PATH"
```
e `source ~/.bashrc`.

## Data sources
- **Zabbix**:
  - Name: (livre)
  - URL: `http://SEU_IP:8181/api_jsonrpc.php`
  - Auth: usuário criado no Zabbix Web (recomendado usuário dedicado).
- **PostgreSQL**:
  - Host: `localhost`
  - Database: `zabbix` (ou o nome que você escolheu)
  - User/Password: credenciais do DB
  - Clique em **Save & test** para validar.
