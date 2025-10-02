# 3) Reboot e verificação

Reinicie e verifique erros de boot:

```bash
sudo systemctl reboot
# Após voltar:
journalctl -b -p err
# Esperado: "No entries"
```
