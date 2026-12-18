source /questions/_shared/linux.sh
node_sh <<'EOF'
systemctl stop lfcs-worker >/dev/null 2>&1 || true
rm -rf /etc/systemd/system/lfcs-worker.service.d
mkdir -p /opt/lfcs
printf '#!/bin/bash\nexec sleep infinity\n' > /opt/lfcs/worker.sh
chmod 755 /opt/lfcs/worker.sh
cat > /etc/systemd/system/lfcs-worker.service <<'UNIT'
[Unit]
Description=A worker

[Service]
ExecStart=/opt/lfcs/worker.sh

[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl start lfcs-worker
EOF
