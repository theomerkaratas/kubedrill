source /questions/_shared/exam.sh
check "The service is running" on kube-new 'systemctl is-active --quiet cri-shim'
check "The service is enabled" on kube-new 'systemctl is-enabled --quiet cri-shim'
check "IP forwarding is persistent" on kube-new 'grep -qsE "^ *net.ipv4.ip_forward *= *1" /etc/sysctl.d/*.conf'
