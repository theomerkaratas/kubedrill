source /questions/_shared/linux.sh
node_sh <<'EOF'
for chain in PREROUTING OUTPUT; do
  iptables -t nat -S $chain | grep -e '--dport 8080' | sed 's/^-A /-D /' | while read -r rule; do iptables -t nat $rule; done || true
done
EOF
