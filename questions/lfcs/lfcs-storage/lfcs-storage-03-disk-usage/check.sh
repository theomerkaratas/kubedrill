source /questions/_shared/linux.sh
chk "/root/lfcs-biggest.txt names the largest file, and it is still there" <<'EOF'
[ "$(tr -d '[:space:]' < /root/lfcs-biggest.txt)" = /var/tmp/lfcs-disk/b/dump.bin ]
[ -f /var/tmp/lfcs-disk/b/dump.bin ]
EOF
chk "The logs older than 30 days are deleted" <<'EOF'
[ -z "$(find /var/tmp/lfcs-disk -name '*.log' -mtime +30)" ]
EOF
chk "The newer logs are still there" <<'EOF'
[ -f /var/tmp/lfcs-disk/a/today.log ]
[ -f /var/tmp/lfcs-disk/recent.log ]
EOF
