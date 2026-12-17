source /questions/_shared/exam.sh
source /questions/_shared/nodes.sh
new_node kube-new
on kube-new 'for f in /etc/sysctl.d/*.conf; do [ -f "$f" ] || continue; sed -i -E "/^ *net\.(bridge\.bridge-nf-call-ip6?tables|ipv4\.ip_forward|ipv4\.conf\.all\.forwarding)/d" "$f"; done'
