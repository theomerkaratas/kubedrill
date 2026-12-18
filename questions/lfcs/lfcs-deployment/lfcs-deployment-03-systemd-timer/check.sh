source /questions/_shared/linux.sh
chk "The service is a oneshot that runs the script" <<'EOF'
systemctl cat lfcs-cleanup.service | grep -E '^Type=oneshot' >/dev/null
systemctl cat lfcs-cleanup.service | grep -E '^ExecStart=/opt/lfcs/cleanup.sh' >/dev/null
EOF
chk "The timer fires every day at 03:30" <<'EOF'
systemctl cat lfcs-cleanup.timer | grep -E '^OnCalendar=(\*-\*-\* )?03:30(:00)?$' >/dev/null
EOF
chk "The timer is persistent" <<'EOF'
systemctl cat lfcs-cleanup.timer | grep -E '^Persistent=true' >/dev/null
EOF
chk "The timer is enabled and active" <<'EOF'
[ "$(systemctl is-enabled lfcs-cleanup.timer)" = enabled ]
[ "$(systemctl is-active lfcs-cleanup.timer)" = active ]
EOF
chk "The script has run (it left its stamp)" <<'EOF'
[ -s /var/tmp/lfcs-cleanup.stamp ]
EOF
