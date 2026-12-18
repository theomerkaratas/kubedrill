source /questions/_shared/linux.sh
node_sh <<'EOF'
ip route del 10.99.0.0/24 2>/dev/null || true
ip netns del lfcs-gw 2>/dev/null || true
ip link del lfcs-a 2>/dev/null || true
rm -f /root/lfcs-route-dev.txt
ip netns add lfcs-gw
ip link add lfcs-a type veth peer name lfcs-b
ip link set lfcs-b netns lfcs-gw
ip addr add 10.88.0.1/24 dev lfcs-a
ip link set lfcs-a up
ip netns exec lfcs-gw ip addr add 10.88.0.2/24 dev lfcs-b
ip netns exec lfcs-gw ip link set lfcs-b up
EOF
