#!/usr/bin/env bash
set -euo pipefail

echo "[1/3] Instalando NGINX..."
sudo apt install -y nginx
sudo sed -i 's/#\s*server_tokens/server_tokens/' /etc/nginx/nginx.conf || true
sudo systemctl restart nginx

echo "[2/3] Instalando PostgreSQL + contrib..."
sudo apt install -y postgresql postgresql-contrib
sudo -iu postgres psql -c "CREATE EXTENSION IF NOT EXISTS adminpack;"

echo "[3/3] Instalando PHP-FPM + extensões..."
sudo apt install -y --no-install-recommends   php php-fpm php-cli php-pear php-gd php-gmp php-bcmath php-mbstring   php-curl php-xml php-zip php-pgsql php-mysql

# default site com suporte a PHP
if [ -f /etc/nginx/sites-available/default ]; then
  sudo mv /etc/nginx/sites-available/default /etc/nginx/sites-available/default.original || true
fi
sudo cp "$(dirname "$0")/../config/nginx_default_site" /etc/nginx/sites-available/default
sudo nginx -t
sudo systemctl restart nginx php8.2-fpm

echo '<?php phpinfo();' | sudo tee /var/www/html/teste.php >/dev/null
echo "[OK] Abra http://IP_DO_SERVIDOR/teste.php para validar."
