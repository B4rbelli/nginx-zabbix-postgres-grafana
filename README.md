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

# NGINX + Zabbix + PostgreSQL + Grafana (Debian 12)

Este repositório reúne um **procedimento completo e estruturado** para instalar e integrar:

- 🌐 **NGINX** (servidor web e proxy reverso)
- 🐘 **PostgreSQL** (banco de dados para o Zabbix)
- 📊 **Zabbix** (monitoramento de infraestrutura)
- 📈 **Grafana** (dashboards e visualizações, incluindo datasource do Zabbix)

## 📂 O que você vai encontrar aqui
- **Documentação passo a passo** (`/docs`) → guias curtos em Markdown organizados por etapas (instalação de pacotes, configuração de banco, setup do Zabbix, ajuste do Grafana etc).
- **Scripts prontos** (`/scripts`) → automações em shell para instalar e configurar os componentes principais.
- **Exemplos de configuração** (`/config`) → arquivos modelo para NGINX, PHP-FPM, PostgreSQL e Zabbix.
- **Makefile** → atalhos para rodar a instalação com comandos simples (`make zabbix`, `make grafana`, `make all`).
- **Script de setup GitHub** (`setup_github.sh`) → ajuda a publicar o projeto rapidamente no seu repositório remoto.

## 🚀 Como usar
Clone o repositório no seu Debian 12 e siga os passos:

```bash
git clone https://github.com/B4rbelli/nginx-zabbix-postgres-grafana.git
cd nginx-zabbix-postgres-grafana

# Exemplo: instalar tudo em sequência
sudo make all

# Ou por etapas
sudo make base
sudo make webdb
sudo make zabbix
sudo make grafana
