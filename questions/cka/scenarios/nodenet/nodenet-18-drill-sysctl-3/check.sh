source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drnot18; [ -s value.txt ] && [ "$(cat value.txt)" = "$(sysctl -n net.ipv4.ip_local_port_range)" ]'; }
check "value.txt has the value" t1
