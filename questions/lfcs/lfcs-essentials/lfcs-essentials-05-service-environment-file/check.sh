source /questions/_shared/linux.sh
chk "lfcs-api is running" <<'EOF'
[ "$(systemctl is-active lfcs-api)" = active ]
EOF
chk "The program got PORT=8443" <<'EOF'
pid=$(systemctl show -p MainPID --value lfcs-api)
[ "$pid" != 0 ]
tr '\0' '\n' < /proc/$pid/environ | grep -x 'PORT=8443' >/dev/null
EOF
chk "The unit file and the program are unchanged" <<'EOF'
grep -x 'EnvironmentFile=/etc/lfcs/api.env' /etc/systemd/system/lfcs-api.service >/dev/null
! grep '8443' /etc/systemd/system/lfcs-api.service >/dev/null
grep 'PORT is not set' /opt/lfcs/api.sh >/dev/null
EOF
