#!/usr/bin/env bash
set -euo pipefail
sudo apt update
sudo apt install -y firmware-linux firmware-linux-free firmware-linux-nonfree ssh wget gnupg2 ca-certificates lsb-release
echo "[OK] Base instalada. Considere alterar a porta do SSH em /etc/ssh/sshd_config e reiniciar o serviço."
