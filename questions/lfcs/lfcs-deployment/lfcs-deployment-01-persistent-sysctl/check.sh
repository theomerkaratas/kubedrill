source /questions/_shared/linux.sh
chk "The running kernel uses 20000 40000" <<'EOF'
[ "$(sysctl -n net.ipv4.ip_local_port_range | tr -s '[:space:]' ' ' | sed 's/ *$//')" = "20000 40000" ]
EOF
chk "The setting is stored in /etc/sysctl.d/90-lfcs-ports.conf" <<'EOF'
grep -E '^[[:space:]]*net\.ipv4\.ip_local_port_range[[:space:]]*=[[:space:]]*20000[[:space:]]+40000[[:space:]]*$' /etc/sysctl.d/90-lfcs-ports.conf >/dev/null
EOF
