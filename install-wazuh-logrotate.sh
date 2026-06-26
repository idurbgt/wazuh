#!/bin/bash
# Install logrotate untuk Wazuh active-responses.log
# Sentradata IR Team - 2026
# Jalankan di setiap agent

echo "=== Install Wazuh AR Logrotate ==="
echo "Host: $(hostname)"

cat > /etc/logrotate.d/wazuh-ar << 'LOGROTATE'
/var/ossec/logs/active-responses.log {
    daily
    rotate 30
    compress
    delaycompress
    missingok
    notifempty
    copytruncate
    dateext
    dateformat -%Y%m%d
}
LOGROTATE

# Verifikasi
echo "[1/3] Config created ✅"
cat /etc/logrotate.d/wazuh-ar

# Test dry-run
echo "[2/3] Testing logrotate..."
logrotate -d /etc/logrotate.d/wazuh-ar 2>&1 | grep -iE "error|warning|rotating" | head -5

# Truncate log lama
echo "[3/3] Truncating old log..."
cp /var/ossec/logs/active-responses.log \
   /var/ossec/logs/active-responses.log.bak-$(date +%Y%m%d) 2>/dev/null
> /var/ossec/logs/active-responses.log

echo "Done ✅ $(hostname)"
