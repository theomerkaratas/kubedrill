source /questions/_shared/linux.sh
node_sh <<'EOF'
iptables -S INPUT | grep -e '--dport 9999' | sed 's/^-A /-D /' | while read -r rule; do iptables $rule; done || true
EOF
