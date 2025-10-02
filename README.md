# NGINX + Zabbix + PostgreSQL + Grafana (Debian 12)

Procedimento automatizado e documentado para instalar e integrar **NGINX**, **PHP-FPM**, **PostgreSQL**, **Zabbix** e **Grafana** em **Linux Debian 12 (Bookworm)**.

> Baseado no procedimento original do autor (Samuel Barbelli). Ajustes feitos para versão atual do Debian e para tornar o processo reproduzível via scripts.

## 📦 Estrutura
```
.
├── README.md
├── LICENSE
├── .gitignore
├── docs
│   ├── 01-debian-basics.md
│   ├── 02-sources-list.md
│   ├── 03-reboot-and-checks.md
│   ├── 04-nginx-php-postgres.md
│   ├── 05-zabbix-install.md
│   ├── 06-zabbix-nginx-conf.md
│   ├── 07-grafana-install.md
│   └── 08-grafana-zabbix-datasource.md
├── scripts
│   ├── 00_check_env.sh
│   ├── 10_install_base.sh
│   ├── 20_sources_list.sh
│   ├── 30_install_nginx_php_postgres.sh
│   ├── 40_config_php_nginx.sh
│   ├── 50_install_zabbix.sh
│   ├── 60_config_zabbix_nginx.sh
│   ├── 70_install_grafana.sh
│   ├── 80_grafana_plugins.sh
│   └── 90_services_restart.sh
└── config
    ├── nginx_default_site
    ├── zabbix_nginx.conf
    ├── php.ini.fragment
    ├── php-fpm.pool.zabbix.sock.sample
    └── pg_hba.conf.fragment
```

## 🚀 Uso rápido
> Execute no **Debian 12** como usuário com sudo.

```bash
git clone https://github.com/SEU_USUARIO/SEU_REPO.git
cd SEU_REPO

# 1) Checagens
sudo ./scripts/00_check_env.sh

# 2) Instalar base (firmware, ssh, wget, etc.)
sudo ./scripts/10_install_base.sh

# 3) Configurar sources.list (opcional, se já estiver OK pule)
sudo ./scripts/20_sources_list.sh

# 4) NGINX + PHP-FPM + PostgreSQL
sudo ./scripts/30_install_nginx_php_postgres.sh
sudo ./scripts/40_config_php_nginx.sh

# 5) Zabbix
sudo ./scripts/50_install_zabbix.sh
sudo ./scripts/60_config_zabbix_nginx.sh

# 6) Grafana + Plugin Zabbix
sudo ./scripts/70_install_grafana.sh
sudo ./scripts/80_grafana_plugins.sh

# 7) Garantir serviços no ar
sudo ./scripts/90_services_restart.sh
```

> Após:  
> - NGINX teste PHP: `http://IP_DO_SERVIDOR/teste.php`  
> - Zabbix Web: `http://IP_DO_SERVIDOR:8181` (exemplo de porta)  
> - Grafana: `http://IP_DO_SERVIDOR:3000` (admin/admin)  

## ⚠️ Notas
- Ajuste domínios, IPs e portas conforme seu ambiente.
- **Senhas** devem ser definidas por você (scripts sinalizam onde interagir).
- Este repo foca laboratório/instalação guiada—avalie *hardening* e boas práticas extras para produção.

## 📄 Licença
MIT

---

## 🧰 Atalhos com Makefile

```bash
# Executar com sudo quando indicado
sudo make base
sudo make sources
sudo make webdb     # NGINX + PHP-FPM + PostgreSQL
sudo make zabbix
sudo make grafana
sudo make all       # tudo em sequência
make status
```

## ⬆️ Publicar no GitHub rapidamente
```bash
./setup_github.sh
# Informe: usuário e nome do repositório
git push -u origin main
```

---

## 🔗 Repositório remoto
URL: `https://github.com/B4rbelli/nginx-zabbix-postgres-grafana.git`

### Publicar diretamente
```bash
./setup_github.sh
git push -u origin main
```

### Ou manualmente
```bash
git init
git add .
git commit -m "Inicial: NGINX + Zabbix + PostgreSQL + Grafana (Debian 12)"
git branch -M main
git remote add origin "https://github.com/B4rbelli/nginx-zabbix-postgres-grafana.git"
git push -u origin main
```
