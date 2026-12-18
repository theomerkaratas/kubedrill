source /questions/_shared/linux.sh
node_sh <<'EOF'
systemctl disable --now lfcs-ticker >/dev/null 2>&1 || true
mkdir -p /opt/lfcs
cat > /opt/lfcs/tick.sh <<'SH'
#!/bin/bash
while true; do date +%T >> /var/log/lfcs-tick.log; sleep 5; done
SH
chmod 755 /opt/lfcs/tick.sh
rm -f /var/log/lfcs-tick.log
cat > /etc/systemd/system/lfcs-ticker.service <<'UNIT'
[Unit]
Description=Writes a line to a log every few seconds

[Service]
ExecStart=/usr/local/bin/lfcs-tick

[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl reset-failed lfcs-ticker >/dev/null 2>&1 || true
systemctl start lfcs-ticker >/dev/null 2>&1 || true
EOF
