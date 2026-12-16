check "IP forwarding is enabled on node01" on node01 '[ "$(sysctl -n net.ipv4.ip_forward)" = 1 ]'
check "IP forwarding is persisted in /etc/sysctl.d/k8s.conf" on node01 'grep -Eq "^[[:space:]]*net.ipv4.ip_forward[[:space:]]*=[[:space:]]*1" /etc/sysctl.d/k8s.conf'
check "The kubelet service is enabled" on node01 'systemctl is-enabled --quiet kubelet'
