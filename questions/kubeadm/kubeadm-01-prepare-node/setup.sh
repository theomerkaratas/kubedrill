source /questions/_shared/nodes.sh
new_node node01
on node01 'rm -f /etc/sysctl.d/k8s.conf; sysctl -w net.ipv4.ip_forward=0; systemctl disable --now kubelet'
