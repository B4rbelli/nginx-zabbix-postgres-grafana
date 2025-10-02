# 7) Instalação do Grafana

```bash
sudo apt install -y gnupg2 apt-transport-https software-properties-common wget

# chave GPG + repo
sudo install -d -m 0755 /etc/apt/keyrings
wget -q -O - https://apt.grafana.com/gpg.key | sudo gpg --dearmor -o /etc/apt/keyrings/grafana.gpg
echo "deb [signed-by=/etc/apt/keyrings/grafana.gpg] https://apt.grafana.com stable main" |   sudo tee /etc/apt/sources.list.d/grafana.list

sudo apt update
sudo apt install -y grafana

# Ajustes no /etc/grafana/grafana.ini conforme seu IP/DNS/porta
sudo systemctl daemon-reload
sudo systemctl enable grafana-server
sudo systemctl start grafana-server
```
Acesso web: `http://IP_DO_SERVIDOR:3000` (admin/admin).
