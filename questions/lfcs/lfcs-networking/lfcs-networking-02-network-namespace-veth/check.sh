source /questions/_shared/linux.sh
chk "The namespace lfcs-red exists" <<'EOF'
ip netns list | grep -E '^lfcs-red' >/dev/null
EOF
chk "veth-host has 10.77.0.1/24 and is up" <<'EOF'
ip -4 -br addr show veth-host | grep '10.77.0.1/24' >/dev/null
ip link show veth-host | grep 'state UP' >/dev/null
EOF
chk "veth-red is inside the namespace with 10.77.0.2/24 and is up" <<'EOF'
ip netns exec lfcs-red ip -4 -br addr show veth-red | grep '10.77.0.2/24' >/dev/null
ip netns exec lfcs-red ip link show veth-red | grep 'state UP' >/dev/null
EOF
chk "The host reaches 10.77.0.2" <<'EOF'
out=$(timeout 3 bash -c 'echo > /dev/tcp/10.77.0.2/9' 2>&1 || true)
echo "$out" | grep -i 'refused' >/dev/null
EOF
