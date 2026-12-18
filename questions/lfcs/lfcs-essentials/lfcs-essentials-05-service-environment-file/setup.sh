source /questions/_shared/linux.sh
node_sh <<'EOF'
systemctl stop lfcs-api >/dev/null 2>&1 || true
rm -rf /etc/lfcs
mkdir -p /opt/lfcs
cat > /opt/lfcs/api.sh <<'SH'
#!/bin/bash
if [ -z "$PORT" ]; then echo "lfcs-api: PORT is not set" >&2; exit 1; fi
echo "lfcs-api listening on $PORT"
exec sleep infinity
SH
chmod 755 /opt/lfcs/api.sh
cat > /etc/systemd/system/lfcs-api.service <<'UNIT'
[Unit]
Description=A small API

[Service]
EnvironmentFile=/etc/lfcs/api.env
ExecStart=/opt/lfcs/api.sh

[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl reset-failed lfcs-api >/dev/null 2>&1 || true
systemctl start lfcs-api >/dev/null 2>&1 || true
EOF
