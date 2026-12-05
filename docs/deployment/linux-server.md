# Despliegue en Linux Server

## Requisitos
- Ubuntu 20.04/22.04, Debian 11/12, RHEL 8/9 o Alpine Linux
- Kernel 3.10+ (para eBPF)
- 512 MB RAM mínimo (recomendado 1 GB)
- Docker 24+ o systemd

## Pasos
```bash
sudo ./scripts/install-linux.sh
sudo systemctl start redarc
sudo systemctl status redarc
```

## Verificación
```bash
curl http://localhost:8080/health
# {"status":"healthy","service":"net-config-svc"}
```
