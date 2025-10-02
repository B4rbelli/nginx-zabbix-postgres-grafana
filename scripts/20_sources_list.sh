#!/usr/bin/env bash
set -euo pipefail
sudo cp /etc/apt/sources.list /etc/apt/sources.list.backup.$(date +%F_%H%M%S)
sudo bash -c 'cat > /etc/apt/sources.list' <<'EOF'
deb http://deb.debian.org/debian bookworm main non-free-firmware contrib non-free
deb-src http://deb.debian.org/debian bookworm main non-free-firmware contrib non-free

deb http://deb.debian.org/debian-security/ bookworm-security main non-free-firmware contrib non-free
deb-src http://deb.debian.org/debian-security/ bookworm-security main non-free-firmware contrib non-free
EOF
sudo apt update
