source /questions/_shared/linux.sh
node_sh <<'EOF'
systemctl disable --now lfcs-cleanup.timer >/dev/null 2>&1 || true
systemctl stop lfcs-cleanup.service >/dev/null 2>&1 || true
rm -f /etc/systemd/system/lfcs-cleanup.service /etc/systemd/system/lfcs-cleanup.timer /var/tmp/lfcs-cleanup.stamp
mkdir -p /opt/lfcs
printf '#!/bin/bash\ndate > /var/tmp/lfcs-cleanup.stamp\n' > /opt/lfcs/cleanup.sh
chmod 755 /opt/lfcs/cleanup.sh
systemctl daemon-reload
systemctl reset-failed >/dev/null 2>&1 || true
EOF
