source /questions/_shared/linux.sh
chk "The limit is in a drop-in file, not in the unit file" <<'EOF'
grep -E '^LimitNOFILE=4096$' /etc/systemd/system/lfcs-worker.service.d/*.conf >/dev/null
! grep 'LimitNOFILE' /etc/systemd/system/lfcs-worker.service >/dev/null
EOF
chk "systemd reports LimitNOFILE=4096" <<'EOF'
[ "$(systemctl show lfcs-worker -p LimitNOFILE --value)" = 4096 ]
EOF
chk "The running process has it, so the service was restarted" <<'EOF'
[ "$(systemctl is-active lfcs-worker)" = active ]
pid=$(systemctl show -p MainPID --value lfcs-worker)
grep 'Max open files' /proc/$pid/limits | grep -E '4096[[:space:]]+4096' >/dev/null
EOF
