#!/bin/sh
# Start cloudflared if cert files exist, otherwise skip
if [ -f /root/.cloudflared/cert.pem ] && [ -f /root/.cloudflared/b11f42d7-3f24-4f96-9ddb-c34d9fb89c0a.json ]; then
  /usr/local/bin/cloudflared tunnel --config /etc/cloudflared/config.yml run b11f42d7-3f24-4f96-9ddb-c34d9fb89c0a &
else
  echo "Warning: Cloudflared certificate files not found. Skipping cloudflared startup."
fi
