# 4) Instalação do NGINX + PHP-FPM + PostgreSQL

## NGINX
```bash
sudo apt install -y nginx
# (opcional) ocultar server_tokens no /etc/nginx/nginx.conf
sudo sed -i 's/#\s*server_tokens/server_tokens/' /etc/nginx/nginx.conf
sudo systemctl restart nginx
```

Acesse `http://IP_DO_SERVIDOR/` para validar.

## PostgreSQL
```bash
sudo apt install -y postgresql postgresql-contrib
sudo -iu postgres psql -c "CREATE EXTENSION IF NOT EXISTS adminpack;"
# Defina senha para o usuário postgres:
sudo -iu postgres psql -c "\password postgres"
```

Ajuste **pg_hba.conf** para `md5` (amostra em `config/pg_hba.conf.fragment`) e reinicie:
```bash
sudo systemctl restart postgresql
```

## PHP-FPM (8.2 ou superior)
```bash
sudo apt install -y --no-install-recommends   php php-fpm php-cli php-pear php-gd php-gmp php-bcmath php-mbstring   php-curl php-xml php-zip php-pgsql php-mysql
```

### Site default com PHP (amostra em `config/nginx_default_site`)
```bash
sudo mv /etc/nginx/sites-available/default /etc/nginx/sites-available/default.original || true
sudo cp config/nginx_default_site /etc/nginx/sites-available/default
sudo nginx -t && sudo systemctl restart nginx php8.2-fpm
```

Teste PHP:
```bash
echo '<?php phpinfo();' | sudo tee /var/www/html/teste.php
# Abra http://IP_DO_SERVIDOR/teste.php
```
