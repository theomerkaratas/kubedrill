source /questions/_shared/linux.sh
chk "lfcs-ticker is running" <<'EOF'
[ "$(systemctl is-active lfcs-ticker)" = active ]
pgrep -f /opt/lfcs/tick.sh >/dev/null
EOF
chk "lfcs-ticker is enabled" <<'EOF'
[ "$(systemctl is-enabled lfcs-ticker)" = enabled ]
EOF
chk "The log is being written" <<'EOF'
sleep 6
[ -s /var/log/lfcs-tick.log ]
EOF
