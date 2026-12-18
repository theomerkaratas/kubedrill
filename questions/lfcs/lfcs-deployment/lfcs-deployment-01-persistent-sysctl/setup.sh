source /questions/_shared/linux.sh
node_sh <<'EOF'
sysctl -w net.ipv4.ip_local_port_range="32768 60999" >/dev/null
rm -f /etc/sysctl.d/90-lfcs-ports.conf
EOF
