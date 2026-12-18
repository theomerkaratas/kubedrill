source /questions/_shared/linux.sh
node_sh <<'EOF'
grep -v 'lfcs\.test' /etc/hosts > /tmp/hosts.lfcs || true
cat /tmp/hosts.lfcs > /etc/hosts
EOF
