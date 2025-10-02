#!/usr/bin/env bash
set -euo pipefail
echo "[CHECK] CPU virtualization:"
egrep -o 'vmx|svm' /proc/cpuinfo | sort -u || true
echo "[CHECK] Debian version:"
cat /etc/os-release || true
echo "[CHECK] Sudo available:"
which sudo || echo "sudo não encontrado"
