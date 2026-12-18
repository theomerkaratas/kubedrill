source /questions/_shared/linux.sh
chk "Incoming port 8080 is redirected to 18080" <<'EOF'
iptables -t nat -S PREROUTING | grep -E -- '--dport 8080.*-j REDIRECT --to-ports 18080' >/dev/null
EOF
chk "Local connections to port 8080 are redirected to 18080" <<'EOF'
iptables -t nat -S OUTPUT | grep -E -- '--dport 8080.*-j REDIRECT --to-ports 18080' >/dev/null
EOF
