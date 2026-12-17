
#!/bin/bash
set -e

SERVICE="cosmic-byte-blitz.service"

sudo systemctl disable --now "$SERVICE" || true
sudo rm -f "/etc/systemd/system/$SERVICE"
sudo systemctl daemon-reload
sudo systemctl reset-failed "$SERVICE" || true

echo "Uninstallation complete."

