# 2) `/etc/apt/sources.list` (Debian 12 Bookworm)

Edite o arquivo:

```bash
sudo nano /etc/apt/sources.list
```

Conteúdo sugerido:

```
deb http://deb.debian.org/debian bookworm main non-free-firmware contrib non-free
deb-src http://deb.debian.org/debian bookworm main non-free-firmware contrib non-free

deb http://deb.debian.org/debian-security/ bookworm-security main non-free-firmware contrib non-free
deb-src http://deb.debian.org/debian-security/ bookworm-security main non-free-firmware contrib non-free
```

Depois:

```bash
sudo apt update
```
