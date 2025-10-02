# 1) Linux Debian — Pacotes básicos

Instale pacotes essenciais:

```bash
sudo apt update
sudo apt install -y firmware-linux firmware-linux-free firmware-linux-nonfree ssh wget
```

- **SSH**: após instalar, se quiser alterar a porta:
  ```bash
  sudo nano /etc/ssh/sshd_config
  # Ajuste a porta (ex.: 5022), salve e reinicie:
  sudo systemctl restart sshd
  ```
