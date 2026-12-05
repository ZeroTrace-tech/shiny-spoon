#!/usr/bin/env bash
set -euo pipefail

echo "=== Instalando RedArc en Linux ==="

USERNAME="redarc"
INSTALL_DIR="/usr/local/bin"
DATA_DIR="/var/lib/redarc"
LOG_DIR="/var/log/redarc"
CONF_DIR="/etc/redarc"

# Crear usuario de servicio
id "$USERNAME" &>/dev/null || useradd --system --create-home --shell /usr/sbin/nologin "$USERNAME"

# Crear directorios
mkdir -p "$DATA_DIR" "$LOG_DIR" "$CONF_DIR"

# Copiar binario (asume que ya se compiló o está presente)
if [ -f "./redarc" ]; then
  cp ./redarc "$INSTALL_DIR/redarc"
  chmod +x "$INSTALL_DIR/redarc"
fi

# Copiar configuración
cp configs/linux/redarc.env "$CONF_DIR/redarc.env"
cp configs/linux/systemd-redarc.service /etc/systemd/system/redarc.service

# Permisos
chown -R "$USERNAME:$USERNAME" "$DATA_DIR" "$LOG_DIR"
chmod 600 "$CONF_DIR/redarc.env"

# Recargar systemd
systemctl daemon-reload
systemctl enable redarc.service

echo "=== Instalación completada. Inicie con: sudo systemctl start redarc ==="
