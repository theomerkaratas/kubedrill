source /questions/_shared/exam.sh
for k in net.bridge.bridge-nf-call-iptables net.bridge.bridge-nf-call-ip6tables net.ipv4.ip_forward net.ipv4.conf.all.forwarding; do
  check "$k = 1 is persistent" on kube-new "grep -qsE '^ *${k//./\\.} *= *1' /etc/sysctl.d/*.conf"
done
