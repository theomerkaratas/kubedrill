source /questions/_shared/linux.sh
node_sh <<'EOF'
ip netns del lfcs-red 2>/dev/null || true
ip link del veth-host 2>/dev/null || true
EOF
